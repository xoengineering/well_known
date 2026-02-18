require 'spec_helper'

RSpec.describe WellKnown::Client do
  let(:client) { described_class.new }
  let(:domain) { 'mastodon.social' }

  describe '#fetch' do
    it 'fetches a well-known URL and returns the response body' do
      stub_request(:get, 'https://mastodon.social/.well-known/nodeinfo')
        .to_return status: 200, body: '{"links":[]}', headers: { 'Content-Type' => 'application/json' }

      response = client.fetch domain, 'nodeinfo'

      expect(response.body).to eq '{"links":[]}'
      expect(response.status).to eq 200
      expect(response.content_type).to eq 'application/json'
    end

    it 'handles domain with https protocol' do
      stub_request(:get, 'https://mastodon.social/.well-known/nodeinfo')
        .to_return status: 200, body: '{}'

      response = client.fetch 'https://mastodon.social', 'nodeinfo'
      expect(response.status).to eq 200
    end

    it 'handles domain with trailing slash' do
      stub_request(:get, 'https://mastodon.social/.well-known/nodeinfo')
        .to_return status: 200, body: '{}'

      response = client.fetch 'mastodon.social/', 'nodeinfo'
      expect(response.status).to eq 200
    end

    it 'fetches host-meta (XML content)' do
      xml = '<?xml version="1.0" encoding="UTF-8"?><XRD xmlns="http://docs.oasis-open.org/ns/xri/xrd-1.0"></XRD>'

      stub_request(:get, 'https://mastodon.social/.well-known/host-meta')
        .to_return status: 200, body: xml, headers: { 'Content-Type' => 'application/xrd+xml' }

      response = client.fetch domain, 'host-meta'

      expect(response.body).to eq xml
      expect(response.content_type).to eq 'application/xrd+xml'
    end

    it 'raises FetchError on HTTP error' do
      stub_request(:get, 'https://mastodon.social/.well-known/nodeinfo')
        .to_return status: 404

      expect { client.fetch(domain, 'nodeinfo') }
        .to raise_error WellKnown::FetchError, /HTTP 404/
    end

    it 'raises FetchError on network error' do
      stub_request(:get, 'https://mastodon.social/.well-known/nodeinfo')
        .to_raise HTTP::ConnectionError.new('Connection refused')

      expect { client.fetch(domain, 'nodeinfo') }
        .to raise_error WellKnown::FetchError, /Connection refused/
    end

    it 'fetches suffixes with dots (security.txt)' do
      stub_request(:get, 'https://example.com/.well-known/security.txt')
        .to_return status: 200, body: 'Contact: security@example.com'

      response = client.fetch 'example.com', 'security.txt'
      expect(response.body).to eq 'Contact: security@example.com'
    end

    it 'fetches suffixes with dots (host-meta.json)' do
      stub_request(:get, 'https://example.com/.well-known/host-meta.json')
        .to_return status: 200, body: '{"links":[]}'

      response = client.fetch 'example.com', 'host-meta.json'
      expect(response.body).to eq '{"links":[]}'
    end
  end

  describe '#url_for' do
    it 'builds the well-known URL for a domain and suffix' do
      url = client.url_for 'mastodon.social', 'nodeinfo'
      expect(url).to eq 'https://mastodon.social/.well-known/nodeinfo'
    end

    it 'strips https:// from domain' do
      url = client.url_for 'https://mastodon.social', 'nodeinfo'
      expect(url).to eq 'https://mastodon.social/.well-known/nodeinfo'
    end

    it 'strips trailing slash from domain' do
      url = client.url_for 'mastodon.social/', 'webfinger'
      expect(url).to eq 'https://mastodon.social/.well-known/webfinger'
    end

    it 'handles suffix with leading dot' do
      url = client.url_for 'example.com', 'security.txt'
      expect(url).to eq 'https://example.com/.well-known/security.txt'
    end
  end

  describe 'initialization options' do
    it 'accepts custom timeout' do
      client = described_class.new timeout: 5
      expect(client.timeout).to eq 5
    end

    it 'accepts follow_redirects option' do
      client = described_class.new follow_redirects: false
      expect(client.follow_redirects).to be false
    end

    it 'defaults to 10 second timeout' do
      expect(client.timeout).to eq 10
    end

    it 'defaults to following redirects' do
      expect(client.follow_redirects).to be true
    end
  end
end
