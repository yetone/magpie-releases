cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6270"
  sha256 arm:   "a659e46386b1ddea083783590ae7cc564be4a98056ea32dfe86c0aa34968d335",
         intel: "2417078bb65ecb2191b9cad964c9e603203ffa42f6f834c6a7c19616c19cbed7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
