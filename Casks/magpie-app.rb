cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5561"
  sha256 arm:   "10691ddbad95c78666229295bc6139271f82a3f1b95b0fc4979984cf0183d572",
         intel: "2a619e467820323c6a71da40d91e7349a2b51f962ada7420e058dc6b5a57fd8a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
