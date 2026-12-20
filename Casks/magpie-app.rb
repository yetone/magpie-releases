cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6956"
  sha256 arm:   "4e0eb92ce471eaa954341aabd0c788c300e0e27764b250280b110621b8916a94",
         intel: "4f7ef43fdefa82a8bcd7dfd6f0eeb6dc452ec5c5a2f077ec32a0d33f09398aed"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
