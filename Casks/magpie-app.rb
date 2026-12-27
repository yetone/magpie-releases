cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7826"
  sha256 arm:   "cd07abc0ce290f6a5b7aa000aef62dfccfaf0e58587c789334c40f526db3ac15",
         intel: "3a830a4e1c088b49b941f739c4bd65d7fdca43cf5c100ede3a6122bf8cba8536"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
