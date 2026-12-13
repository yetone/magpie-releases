cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6344"
  sha256 arm:   "40f52937070c046ef628fefaa26d098c8fa59f44a3ef349ecb264e581e61cbf7",
         intel: "dd42809a6d20065a9dfe3017fc414ad2f34cbaa4688a5b3703326470adbdaea7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
