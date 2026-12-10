cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6083"
  sha256 arm:   "a7f8a888a10748c8f1bc43aff173744d046c8752c73eca4a1a31910748b03c1f",
         intel: "85010b001b09ecca3b68dad1340057837db72c18e0d005fd3ed26a90c17874f1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
