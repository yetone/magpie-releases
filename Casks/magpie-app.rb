cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6826"
  sha256 arm:   "9fb9d136c8949333d08aa8e82be029dde70bc0181562e84e143ea6894711715a",
         intel: "a14112cdd1f219578922bb252218ae34d38592a821737095533a7bf2bfdabc71"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
