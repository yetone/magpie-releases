cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7969"
  sha256 arm:   "ce534d02cefe37ac72d2699ed021c75bbc2fa0668de596650b51b1735bd92042",
         intel: "92333d92a251046deb947c99849f5d51ce44f8a78d86ed40ffcfaab831068a85"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
