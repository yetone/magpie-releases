cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5762"
  sha256 arm:   "6e1c09292e91dde0fa861e5ff08316383d65239651842ab2b4a116ba92ea3991",
         intel: "810d7533b98e7282bb7579623d039c3676757b554d03b55d2848dbd440f2a96f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
