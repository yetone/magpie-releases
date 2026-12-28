cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7926"
  sha256 arm:   "2d2971e6d3a055a363e947458b60046be5481cbad1485db543edd6ba33b85a3a",
         intel: "dbc59471a3e136110168500b2f738ec38220398a723e5f1e11c209dfc105b8ea"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
