module WellKnown
  # Base error class for all WellKnown errors
  class Error < StandardError; end

  # Raised when fetching a well-known URL fails
  class FetchError < Error; end
end
