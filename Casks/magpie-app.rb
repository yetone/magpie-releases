cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6140"
  sha256 arm:   "0d70372294365441ad2a2d651d1c8f242adbb2b9e3539c78e3842245de7c1112",
         intel: "829b17034d7900b378561d4f9a1b4372ee972d2fe624c94bea8d255b1e572193"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
