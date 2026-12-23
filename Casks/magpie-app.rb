cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7153"
  sha256 arm:   "5a102448ca75cbc497a2b799707c9bec63b2e4958e96f620b956f6185cd84364",
         intel: "949040b763cd04c910a098c1986c17f08df4e1ac5fb969d9587e9667ff7f5001"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
