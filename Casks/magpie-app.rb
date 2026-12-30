cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8054"
  sha256 arm:   "75424b857589ecfad1fefdef23105a70d127395d7f079a25e4d0ca5a1e108444",
         intel: "50fa3a3903081ba602ae36927e5efc962496a79c3387adbeb77fa6dab16d9cf8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
