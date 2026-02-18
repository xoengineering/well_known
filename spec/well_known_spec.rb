require 'spec_helper'

RSpec.describe WellKnown do
  describe '.client' do
    it 'returns a WellKnown::Client instance' do
      expect(described_class.client).to be_a WellKnown::Client
    end
  end

  describe 'VERSION' do
    it 'has a version number' do
      expect(WellKnown::VERSION).not_to be_nil
    end

    it 'follows semver format' do
      expect(WellKnown::VERSION).to match(/\A\d+\.\d+\.\d+\z/)
    end
  end

  describe 'end-to-end workflow' do
    it 'fetches a well-known URL using the convenience method' do
      stub_request(:get, 'https://example.com/.well-known/nodeinfo')
        .to_return status: 200, body: '{"links":[]}', headers: { 'Content-Type' => 'application/json' }

      client = described_class.client
      response = client.fetch 'example.com', 'nodeinfo'

      expect(response.status).to eq 200
      expect(response.body).to eq '{"links":[]}'
      expect(response.content_type).to eq 'application/json'
    end

    it 'checks registry and fetches a registered well-known URL' do
      expect(WellKnown::Registry.registered?('nodeinfo')).to be true

      stub_request(:get, 'https://mastodon.social/.well-known/nodeinfo')
        .to_return status: 200, body: '{"links":[]}'

      client = described_class.client
      response = client.fetch 'mastodon.social', 'nodeinfo'

      expect(response.status).to eq 200
    end
  end
end
