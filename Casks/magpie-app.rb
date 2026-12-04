cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5615"
  sha256 arm:   "1040d8ab749a49b07b29913c9d1d498e8acefb07497f5364093997c3f142148d",
         intel: "27de95f08a384f609eddb8ba343d0351088163b200b42490ec15f5a166105a74"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
