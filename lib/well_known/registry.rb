require 'yaml'

module WellKnown
  # IANA Well-Known URI registry
  # https://www.iana.org/assignments/well-known-uris/well-known-uris.xhtml
  module Registry
    YAML_FILE = YAML.load_file File.expand_path 'registry.yml', __dir__
    ENTRIES   = REGISTRY_YAML_FILE.transform_values { it.transform_keys &:to_sym }.freeze

    class << self
      # Check if a URI suffix is registered in the IANA registry
      # @param suffix [String]
      # @return [Boolean]
      def registered?(suffix) = ENTRIES.key? suffix

      # Return all registered entries
      # @return [Hash]
      def entries = ENTRIES

      # Find entry details for a given URI suffix
      # @param suffix [String]
      # @return [Hash, nil]
      def find(suffix) = ENTRIES[suffix]

      # Return all registered URI suffixes
      # @return [Array<String>]
      def suffixes = ENTRIES.keys
    end
  end
end
