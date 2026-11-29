cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5065"
  sha256 arm:   "f8317fd56d06b04f3993d6170a8c2ae3e839bc0181826f7fdf413f6bcfc85938",
         intel: "0200cec2cb6b7963732090603c17b32a4c1870fc05539d63eeea33d1c404b671"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
