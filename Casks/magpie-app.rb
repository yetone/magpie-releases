cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6572"
  sha256 arm:   "f3c5d84ca964cd52d2e64062f14b10adbb3a37be992e0bc1bfebb3c199d4311e",
         intel: "22cb685f70371cc2d9763a7807a61fad766b99f9c43149644135a775bb0d6905"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
