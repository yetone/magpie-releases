cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8183"
  sha256 arm:   "d77a8cf4242471dfa29ed3a3e981f4a555b6dc0fe598e9ee76bbf3f3a36f5b90",
         intel: "ae52d72793ad86fed8b658d55cf3fd1130b65414ca676de349b857da9589ffd0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
