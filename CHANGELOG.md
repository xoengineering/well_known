# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this gem uses to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.1.0] - 2026-02-18

### Added

- Initial release
- Client for fetching `/.well-known/{suffix}` URLs from any domain
- Full IANA well-known URI registry (96 entries)
- Registry lookup via `.registered?`, `.find`, `.entries`, `.suffixes`
- Response object with body, status, content_type, headers
- Thorough test suite
