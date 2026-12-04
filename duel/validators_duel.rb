# frozen_string_literal: true

require "floss_funding"

setup do
  @config_hash = {
    "library_name" => "example-gem",
    "funding_uri" => "https://github.com/sponsors/pboling",
    "funding_donation_uri" => "https://opencollective.com/galtzo-floss",
    "homepage" => "https://github.com/galtzo-floss/example-gem",
    "authors" => ["Peter H. Boling", "Contributor Two"],
    "nested" => {
      "support_url" => "https://discord.gg/3qme4XHNKN",
      "description" => "Short clean description",
      "tags" => ["ruby", "funding", "floss", "oss"]
    }
  }.freeze
  @urls = [
    "https://github.com/sponsors/pboling",
    "https://opencollective.com/galtzo-floss",
    "http://example.com/funding",
    "ftp://invalid.example.com/nope",
    "not a url at all"
  ].freeze
end

duel "validators: sanitize_config on nested config hash" do
  FlossFunding::Validators.sanitize_config(@config_hash)
end

duel "validators: valid_url? across 5 URLs" do
  @urls.map { |url| FlossFunding::Validators.valid_url?(url) }
end
