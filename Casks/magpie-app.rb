cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6287"
  sha256 arm:   "e15b77a41d7322c9cd56908cceef4c990067e564a3b04b1fde602940b00469d0",
         intel: "11d9fbc1effd56d042ae81f1c7bcd9c8560c270d8600d903eab837ea7b3704ad"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
