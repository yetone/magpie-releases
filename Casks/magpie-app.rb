cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8041"
  sha256 arm:   "35c37598e783494b7cbb3f9c9c89dcf22ca1335735a3d17531b712e0d3e93730",
         intel: "5dc9959d0e0145fa8b6a34f7b96500a9bdc84818969632884b9d8a151dc7f8f4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
