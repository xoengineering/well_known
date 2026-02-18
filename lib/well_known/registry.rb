module WellKnown
  # IANA Well-Known URI registry
  # https://www.iana.org/assignments/well-known-uris/well-known-uris.xhtml
  module Registry
    ENTRIES = {
      'acme-challenge' => {
        change_controller: 'IETF', reference: 'RFC 8555, Section 8.3'
      },
      'agent-card.json' => {
        change_controller: 'Linux Foundation', reference: 'A2A Project Specification'
      },
      'amphtml' => {
        change_controller: 'AMP Project (OpenJS Foundation)', reference: 'Google AMP Cache Update'
      },
      'api-catalog' => {
        change_controller: 'IETF', reference: 'RFC 9727'
      },
      'appspecific' => {
        change_controller: 'Bruce Leban', reference: 'well-known-uri-appspecific'
      },
      'ashrae' => {
        change_controller: 'ASHRAE', reference: 'BACnet Addenda Add-135-2012am'
      },
      'assetlinks.json' => {
        change_controller: 'Google Inc.', reference: 'Digital Asset Links'
      },
      'broadband-labels' => {
        change_controller: 'BITAG', reference: 'BITAG Broadband Labels'
      },
      'brski' => {
        change_controller: 'IETF', reference: 'RFC 8995'
      },
      'caldav' => {
        change_controller: 'IETF', reference: 'RFC 6764'
      },
      'carddav' => {
        change_controller: 'IETF', reference: 'RFC 6764'
      },
      'change-password' => {
        change_controller: 'W3C', reference: 'W3C WebAppSec Change Password'
      },
      'cmp' => {
        change_controller: 'IETF', reference: 'RFC 9811, RFC 9482'
      },
      'coap' => {
        change_controller: 'IETF', reference: 'RFC 8323'
      },
      'coap-eap' => {
        change_controller: 'IETF', reference: 'RFC 9820'
      },
      'core' => {
        change_controller: 'IETF', reference: 'RFC 6690'
      },
      'csaf' => {
        change_controller: 'OASIS Open', reference: 'CSAF Version 2.0'
      },
      'csaf-aggregator' => {
        change_controller: 'OASIS Open', reference: 'CSAF Version 2.0'
      },
      'csvm' => {
        change_controller: 'W3C', reference: 'W3C Tabular Data Model'
      },
      'did.json' => {
        change_controller: 'W3C CCG', reference: 'DID Method Web'
      },
      'did-configuration.json' => {
        change_controller: 'DIF', reference: 'DID Configuration'
      },
      'dnt' => {
        change_controller: 'W3C', reference: 'W3C Tracking DNT Status'
      },
      'dnt-policy.txt' => {
        change_controller: 'EFF', reference: 'EFF DNT Policy'
      },
      'dots' => {
        change_controller: 'IETF', reference: 'RFC 9132'
      },
      'easy-proxy' => {
        change_controller: 'The G3 Project', reference: 'G3 Project'
      },
      'ecips' => {
        change_controller: 'Wei Tang', reference: 'ECIPS URI Specification'
      },
      'edhoc' => {
        change_controller: 'IETF', reference: 'RFC 9528'
      },
      'enterprise-network-security' => {
        change_controller: 'ETSI TC CYBER', reference: 'ETSI TS 103 523-5'
      },
      'enterprise-transport-security' => {
        change_controller: 'ETSI TC CYBER', reference: 'ETSI TS 103 523-3'
      },
      'est' => {
        change_controller: 'IETF', reference: 'RFC 7030, RFC 9148'
      },
      'funding-manifest-urls' => {
        change_controller: 'floss.fund', reference: 'FundingJSON.org'
      },
      'genid' => {
        change_controller: 'W3C', reference: 'RDF 1.1 Concepts'
      },
      'gnap-as-rs' => {
        change_controller: 'IETF', reference: 'RFC 9767, Section 3.1'
      },
      'gpc.json' => {
        change_controller: 'Global Privacy Control Project', reference: 'GPC Specification'
      },
      'gs1resolver' => {
        change_controller: 'GS1', reference: 'GS1 Digital Link'
      },
      'hoba' => {
        change_controller: 'IETF', reference: 'RFC 7486, Section 6'
      },
      'host-meta' => {
        change_controller: 'IETF', reference: 'RFC 6415'
      },
      'host-meta.json' => {
        change_controller: 'IETF', reference: 'RFC 6415'
      },
      'hosting-provider' => {
        change_controller: 'Automattic Inc.', reference: 'Automattic Hosting Provider'
      },
      'http-opportunistic' => {
        change_controller: 'IETF', reference: 'RFC 8164 (OBSOLETED)'
      },
      'ic-domains' => {
        change_controller: 'DFINITY Foundation', reference: 'Internet Computer'
      },
      'idp-proxy' => {
        change_controller: 'IETF', reference: 'RFC 8827'
      },
      'jmap' => {
        change_controller: 'IETF', reference: 'RFC 8620, Section 2.2'
      },
      'keybase.txt' => {
        change_controller: 'The Keybase Project', reference: 'Keybase Well-Known'
      },
      'knx' => {
        change_controller: 'KNX Association', reference: 'KNX Cloud Specification'
      },
      'looking-glass' => {
        change_controller: 'M. Stubbig', reference: 'RFC 8522, Section 2'
      },
      'masque' => {
        change_controller: 'IETF', reference: 'RFC 9298, RFC 9484'
      },
      'matrix' => {
        change_controller: 'The Matrix.org Foundation C.I.C.', reference: 'Matrix Spec'
      },
      'mercure' => {
        change_controller: 'Les-Tilleuls.coop', reference: 'Mercure Protocol'
      },
      'mta-sts.txt' => {
        change_controller: 'IETF', reference: 'RFC 8461'
      },
      'nfv-oauth-server-configuration' => {
        change_controller: 'ETSI', reference: 'ETSI GS NFV-SEC 022'
      },
      'ni' => {
        change_controller: 'IETF', reference: 'RFC 6920'
      },
      'nodeinfo' => {
        change_controller: 'NodeInfo Developer Community', reference: 'NodeInfo Diaspora'
      },
      'nostr.json' => {
        change_controller: 'Nostr Developer Community', reference: 'Nostr NIP-05'
      },
      'oauth-authorization-server' => {
        change_controller: 'IESG', reference: 'RFC 8414, Section 3'
      },
      'oauth-protected-resource' => {
        change_controller: 'IETF', reference: 'RFC 9728, Section 3'
      },
      'ohttp-gateway' => {
        change_controller: 'IETF', reference: 'RFC 9540'
      },
      'openid-federation' => {
        change_controller: 'OpenID Foundation', reference: 'OpenID Federation 1.0'
      },
      'open-resource-discovery' => {
        change_controller: 'SAP SE', reference: 'SAP Open Resource Discovery'
      },
      'openid-configuration' => {
        change_controller: 'OpenID Foundation', reference: 'OpenID Connect Discovery 1.0'
      },
      'openorg' => {
        change_controller: 'Christopher Gutteridge', reference: 'Open Data Portal'
      },
      'oslc' => {
        change_controller: 'OASIS', reference: 'OSLC Core Version 3.0'
      },
      'pki-validation' => {
        change_controller: 'CA/Browser Forum', reference: 'Baseline Requirements'
      },
      'posh' => {
        change_controller: 'IETF', reference: 'RFC 7711'
      },
      'privacy-sandbox-attestations.json' => {
        change_controller: 'Google Inc.', reference: 'Privacy Sandbox Attestation'
      },
      'private-token-issuer-directory' => {
        change_controller: 'IETF', reference: 'RFC 9578'
      },
      'probing.txt' => {
        change_controller: 'IETF', reference: 'RFC 9511'
      },
      'pvd' => {
        change_controller: 'IETF', reference: 'RFC 8801'
      },
      'rd' => {
        change_controller: 'IETF', reference: 'RFC 9176'
      },
      'related-website-set.json' => {
        change_controller: 'Google Inc.', reference: 'Related Website Sets'
      },
      'reload-config' => {
        change_controller: 'IETF', reference: 'RFC 6940'
      },
      'repute-template' => {
        change_controller: 'IETF', reference: 'RFC 7072'
      },
      'resourcesync' => {
        change_controller: 'NISO', reference: 'Open Archives ResourceSync'
      },
      'sbom' => {
        change_controller: 'IETF', reference: 'RFC 9472'
      },
      'security.txt' => {
        change_controller: 'IETF', reference: 'RFC 9116'
      },
      'ssf-configuration' => {
        change_controller: 'OpenID Shared Signals WG', reference: 'OpenID Shared Signals Framework'
      },
      'ssh-known-hosts' => {
        change_controller: 'David Crawshaw', reference: 'C2SP Well-Known SSH Hosts'
      },
      'sshfp' => {
        change_controller: 'Cynthia Revström', reference: 'SSHFP Specification'
      },
      'stun-key' => {
        change_controller: 'IETF', reference: 'RFC 7635'
      },
      'terraform.json' => {
        change_controller: 'HashiCorp', reference: 'Terraform Remote Discovery'
      },
      'thread' => {
        change_controller: 'Thread Group Inc.', reference: 'Thread Group Specifications'
      },
      'time' => {
        change_controller: 'Poul-Henning Kamp', reference: 'FreeBSD Time Specification'
      },
      'timezone' => {
        change_controller: 'IESG', reference: 'RFC 7808'
      },
      'tdmrep.json' => {
        change_controller: 'W3C', reference: 'W3C TDM Report'
      },
      'tor-relay' => {
        change_controller: 'Tor Project', reference: 'Tor Relay Well-Known URI'
      },
      'traffic-advice' => {
        change_controller: 'Jeremy Roman', reference: 'Private Prefetch Proxy'
      },
      'trust.txt' => {
        change_controller: 'JournalList.net', reference: 'Trust.txt Reference'
      },
      'uma2-configuration' => {
        change_controller: 'Kantara UMA WG', reference: 'UMA 2.0 OAuth Grant'
      },
      'void' => {
        change_controller: 'W3C', reference: 'Vocabulary of Interlinked Data'
      },
      'webauthn' => {
        change_controller: 'W3C', reference: 'WebAuthn Level 3'
      },
      'webfinger' => {
        change_controller: 'IETF', reference: 'RFC 7033'
      },
      'webhook-authorized-senders.json' => {
        change_controller: 'Intempus ApS', reference: 'Webhook Authorization'
      },
      'webweaver.json' => {
        change_controller: 'DigiOnline GmbH', reference: 'WebWeaver Well-Known Resource'
      },
      'wot' => {
        change_controller: 'W3C WoT WG', reference: 'W3C WoT Discovery'
      }
    }.freeze

    class << self
      # Check if a URI suffix is registered in the IANA registry
      # @param suffix [String]
      # @return [Boolean]
      def registered? suffix
        ENTRIES.key? suffix
      end

      # Return all registered entries
      # @return [Hash]
      def entries
        ENTRIES
      end

      # Find entry details for a given URI suffix
      # @param suffix [String]
      # @return [Hash, nil]
      def find suffix
        ENTRIES[suffix]
      end

      # Return all registered URI suffixes
      # @return [Array<String>]
      def suffixes
        ENTRIES.keys
      end
    end
  end
end
