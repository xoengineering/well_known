require 'spec_helper'

RSpec.describe WellKnown::Registry do
  describe '.registered?' do
    it 'returns true for a known IANA URI suffix' do
      expect(described_class.registered?('nodeinfo')).to be true
    end

    it 'returns true for webfinger' do
      expect(described_class.registered?('webfinger')).to be true
    end

    it 'returns true for host-meta' do
      expect(described_class.registered?('host-meta')).to be true
    end

    it 'returns true for security.txt' do
      expect(described_class.registered?('security.txt')).to be true
    end

    it 'returns false for an unregistered suffix' do
      expect(described_class.registered?('totally-made-up')).to be false
    end
  end

  describe '.entries' do
    it 'returns a hash of all registered entries' do
      entries = described_class.entries
      expect(entries).to be_a Hash
      expect(entries).not_to be_empty
    end

    it 'contains expected keys' do
      entries = described_class.entries
      expect(entries).to have_key 'nodeinfo'
      expect(entries).to have_key 'webfinger'
      expect(entries).to have_key 'host-meta'
    end

    it 'each entry has a reference' do
      entry = described_class.entries['nodeinfo']
      expect(entry[:reference]).not_to be_nil
    end

    it 'each entry has a change_controller' do
      entry = described_class.entries['webfinger']
      expect(entry[:change_controller]).not_to be_nil
    end

    it 'returns a frozen hash' do
      expect(described_class.entries).to be_frozen
    end
  end

  describe '.find' do
    it 'returns entry details for a known suffix' do
      entry = described_class.find('nodeinfo')
      expect(entry).to be_a Hash
      expect(entry[:change_controller]).to eq 'NodeInfo Developer Community'
    end

    it 'returns nil for an unknown suffix' do
      expect(described_class.find('totally-made-up')).to be_nil
    end
  end

  describe '.suffixes' do
    it 'returns an array of all registered URI suffixes' do
      suffixes = described_class.suffixes
      expect(suffixes).to be_an Array
      expect(suffixes).to include 'nodeinfo'
      expect(suffixes).to include 'webfinger'
      expect(suffixes).to include 'openid-configuration'
    end
  end
end
