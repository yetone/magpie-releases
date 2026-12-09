cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6015"
  sha256 arm:   "b2f965655272749790e88082641c39570ac33addc8d73423045f588ae8df01ab",
         intel: "13336e823359b5ba1ba65ee57834f36bc2fb15b23b7de6a8615c31aca1f88536"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
