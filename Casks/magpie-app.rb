cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5456"
  sha256 arm:   "ab02801b2d035eccc4ebc7b1612e0082976b289e4cd3ac281b095b179b0bf5e1",
         intel: "b61f651e42dea8bd5ade0dac7bd342afe7fab8032f03ecd0b352cce5bf0ed6d6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
