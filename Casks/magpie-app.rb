cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5602"
  sha256 arm:   "80fd8df3da4a34aaf78b2c2b9f929731c52d486038828d791f412981e6ae3e79",
         intel: "269c86621ab012a579814fcd278398dafd9cc456b39b74f7f340ab503becde36"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
