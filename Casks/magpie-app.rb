cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7745"
  sha256 arm:   "a0ddaa7b978a3809d301edebe92f2509dc87eb5dffa966169cd940ac8127f62f",
         intel: "d4588a8fd88c36a9f8e870a9e62fa27968bb4a97b50a5536604fc8e973db2aaf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
