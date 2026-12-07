cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5891"
  sha256 arm:   "66a3581ae1543596f8b51b5adc57ea66d6444a4accc33202a10f6e43fe7b532a",
         intel: "bca6a4379e0e89b99aa21fe9223b126f362e27c464521e38e9bec37890fd2187"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
