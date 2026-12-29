cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8028"
  sha256 arm:   "3f5b86890329b5afdb9077dafc7ba7e7574a34841379e451ee9eb8fe57301b2c",
         intel: "180fb4e3355bc67d0713041d69cf7833bf05e23886f75c0afd14e7bc967a2cc0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
