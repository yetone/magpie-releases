cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5421"
  sha256 arm:   "79658ba21aed5f25d86deb1d36ad8b1993424145268f40fb996fc73b78f9ef45",
         intel: "ead6f99415c04fd991546196592bd1f48625c50e8c3d393fb213f1ec570c7e88"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
