cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6954"
  sha256 arm:   "2e8e7342fd04cfcebb1026ccd49d8d4a4010a97cea7ea12029fff331df2a8b09",
         intel: "69c243ae90b3e83ae9f598b0b8c4061c093a9dcef187e9a8d093796c0a11d5a6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
