cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6389"
  sha256 arm:   "e29bf61121376361e094466fb053c7d79b86fcafb74fbdb10674b5ce28ea1b3a",
         intel: "d8585d5dfb27e0fefa28f6327853bd89258be725ff7a2d3d0e7fb2da41791f87"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
