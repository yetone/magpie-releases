cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6771"
  sha256 arm:   "5f3b16131d4e7ea0bd45b31affbf0758d05823db4a44cfeaad7512fcb1fa72e5",
         intel: "977c9ff080317461bd72541eed36fd966422d45b8f76326f70406bb98146c007"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
