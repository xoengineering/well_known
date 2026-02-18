require 'http'
require 'uri'

module WellKnown
  # Client for fetching well-known URLs from any domain
  #
  # @example Fetch nodeinfo
  #   client = WellKnown::Client.new
  #   response = client.fetch("mastodon.social", "nodeinfo")
  #   puts response.body
  class Client
    WELL_KNOWN_PREFIX = '/.well-known/'.freeze

    attr_reader :timeout, :follow_redirects

    # Initialize a new client
    # @param timeout [Integer] HTTP timeout in seconds (default: 10)
    # @param follow_redirects [Boolean] Whether to follow HTTP redirects (default: true)
    def initialize timeout: 10, follow_redirects: true
      @timeout = timeout
      @follow_redirects = follow_redirects
    end

    # Fetch a well-known URL for a domain
    # @param domain [String] The domain to fetch from (e.g., "mastodon.social")
    # @param suffix [String] The well-known URI suffix (e.g., "nodeinfo")
    # @return [WellKnown::Response]
    # @raise [WellKnown::FetchError] If the request fails
    def fetch domain, suffix
      url = url_for domain, suffix
      response = http_client.get url

      raise FetchError, "HTTP #{response.code}" unless response.status.success?

      Response.new body:         response.body.to_s,
                   status:       response.code,
                   content_type: response.content_type.mime_type,
                   headers:      response.headers.to_h
    rescue HTTP::Error => e
      raise FetchError, "HTTP request failed: #{e.message}"
    end

    # Build the well-known URL for a domain and suffix
    # @param domain [String] The domain (e.g., "mastodon.social")
    # @param suffix [String] The URI suffix (e.g., "nodeinfo")
    # @return [String] The full URL
    def url_for domain, suffix
      host = normalize_host domain
      "https://#{host}#{WELL_KNOWN_PREFIX}#{suffix}"
    end

    private

    def http_client
      client = HTTP.timeout timeout
      client = client.follow if follow_redirects
      client
    end

    def normalize_host domain
      domain = domain.sub(%r{\Ahttps?://}, '')
      domain = domain.chomp('/')
      URI.parse("https://#{domain}").host
    end
  end
end
