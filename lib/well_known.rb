require_relative 'well_known/version'
require_relative 'well_known/errors'
require_relative 'well_known/registry'
require_relative 'well_known/response'
require_relative 'well_known/client'

# Discover and fetch well-known URLs (RFC 8615) for any domain
#
# @example Fetch a well-known URL
#   client = WellKnown::Client.new
#   response = client.fetch("mastodon.social", "nodeinfo")
#
# @example Check if a URI suffix is registered
#   WellKnown::Registry.registered?("nodeinfo") # => true
module WellKnown
  class << self
    # Create a new WellKnown client
    # @return [WellKnown::Client]
    def client = Client.new
  end
end
