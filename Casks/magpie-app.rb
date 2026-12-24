cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7485"
  sha256 arm:   "4bb44d0ff4f12bd3e180a01228cde228c1d6b5c8906ed38a27522700fd0aa6a2",
         intel: "438420cf7a228a75aa30788c2649ff26539982764d3d7625a4b6e909f3db7f3b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
