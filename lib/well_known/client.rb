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

    attr_reader :follow_redirects, :timeout

    # Initialize a new client
    # @param follow_redirects [Boolean] Whether to follow HTTP redirects (default: true)
    # @param timeout [Integer] HTTP timeout in seconds (default: 10)
    def initialize follow_redirects: true, timeout: 10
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

    # Discover all well-known URLs that respond successfully on a domain
    # @param domain [String] The domain to scan (e.g., "mastodon.social")
    # @param suffixes [Array<String>] URI suffixes to try (default: all IANA-registered suffixes)
    # @return [Hash{String => WellKnown::Response}] suffix => response for each successful fetch
    def discover_all domain, suffixes: Registry.suffixes
      suffixes.each_with_object({}) do |suffix, results|
        results[suffix] = fetch domain, suffix
      rescue FetchError
        next
      end
    end

    # Build the well-known URL for a domain and suffix
    # @param domain [String] The domain (e.g., "mastodon.social")
    # @param suffix [String] The URI suffix (e.g., "nodeinfo")
    # @return [String] The full URL
    def url_for domain, suffix
      domain = domain.delete_prefix 'https://'
      domain = domain.delete_prefix 'http://'
      domain = domain.chomp '/'

      host = URI.parse("https://#{domain}").host
      path = [WELL_KNOWN_PREFIX, suffix].join

      URI::HTTPS.build(host: host, path: path).to_s
    end

    private

    def http_client
      client = HTTP.timeout timeout
      client = client.follow if follow_redirects
      client
    end
  end
end
