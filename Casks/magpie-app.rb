cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6084"
  sha256 arm:   "ae5c22a6bb54f5dedf57b11e05994e9f094850ce7cbfa811da70843b4afe03b6",
         intel: "ff165c648b1a5435ac80492f15ac0ebdcc2bbaad9e0dad8163ff619ceae8a60f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
