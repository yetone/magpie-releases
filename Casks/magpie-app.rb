cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5094"
  sha256 arm:   "32c88538581c45c3cb55f1ed07758fa112f26fc28f9d739a7d57383d2a94a88e",
         intel: "b121003856c3e16a68541c0534a38e12de544328645058db92b6357e591dbe47"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
