cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5710"
  sha256 arm:   "cf6d06fbbf2e5999e8f72c568adddd286e083f53b0ff846b98ee0b32b3aa4533",
         intel: "fc21001551c31529eba27ac3a918349e003c800bf7600040cf677b1c43fe01b3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
