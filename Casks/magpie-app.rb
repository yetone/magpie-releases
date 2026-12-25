cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7606"
  sha256 arm:   "7a147792770600cd229c5a788d2416eae9c21602c8bfd19fb93fecbf70df5b2c",
         intel: "2e0dc795d4699d085b728df6176e4714dcca3231e9388aba8065de20ed29b0f7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
