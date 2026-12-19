cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6721"
  sha256 arm:   "8f6444e29565490e631cc2cee3f748207280c45bb6111bb74917e42019d3401b",
         intel: "03b85abe8b5a1997734788fb07876a60058f41e586c87f27c68d0b64ccec2357"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
