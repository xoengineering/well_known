module WellKnown
  # Wraps an HTTP response from a well-known URL fetch
  class Response
    attr_reader :body, :status, :content_type, :headers

    def initialize body:, status:, content_type: nil, headers: {}
      @body         = body
      @status       = status
      @content_type = content_type
      @headers      = headers
    end

    def success?
      (200...300).cover? status
    end
  end
end
