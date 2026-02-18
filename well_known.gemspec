require_relative 'lib/well_known/version'

Gem::Specification.new do |spec|
  spec.name     = 'well_known'
  spec.version  = WellKnown::VERSION
  spec.authors  = ['Shane Becker']
  spec.email    = ['veganstraightedge@gmail.com']
  spec.homepage = 'https://github.com/xoengineering/well_known'

  spec.summary     = 'Discover well-known URLs for any domain'
  spec.description = <<~DESCRIPTION
    A pure Ruby client for discovering and fetching well-known URLs (RFC 8615)
    from any domain. Includes the full IANA well-known URI registry.
  DESCRIPTION

  spec.license = 'MIT'

  spec.metadata['source_code_uri'] = spec.homepage
  spec.metadata['changelog_uri']   = "#{spec.homepage}/blob/main/CHANGELOG.md"

  spec.metadata['rubygems_mfa_required'] = 'true'
  spec.required_ruby_version             = '>= 4.0.0'

  spec.files = Dir.glob(
    %w[
      lib/**/*.rb
      lib/**/*.yml
      CHANGELOG.md
      LICENSE.txt
      README.md
    ]
  ).reject { File.directory? it }

  spec.bindir        = 'exe'
  spec.executables   = spec.files.grep(%r{\Aexe/}) { File.basename it }
  spec.require_paths = ['lib']

  # Runtime dependencies
  spec.add_dependency 'http', '~> 5.0'
end
