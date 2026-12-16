cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6641"
  sha256 arm:   "f3030e7c8734ee232770b48f3bbd9f1d3a039035c2b751a30ebb8e860702ffb9",
         intel: "b3c74993541e39dd2db447e363a91ff7163f94189d65f25866c0266ad7596a33"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
