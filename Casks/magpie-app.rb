cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5328"
  sha256 arm:   "58131d9caccf57e8553550fc53337bfff2f600ef960f834228e9d7afe5510d1e",
         intel: "cdd5929e37829abece5b24cfc6e47d598e9a3a03cb53e27377409cbf405c4446"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
