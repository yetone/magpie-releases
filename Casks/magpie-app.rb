cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5577"
  sha256 arm:   "582f3dbaca051caf8783c9c206f9eb0f9e642db9e9c4d08ee4c24ee47cdf131a",
         intel: "e348cccad7b456e16fdd13e92c4a516639221b97f497aded4e5d728bb27912a1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
