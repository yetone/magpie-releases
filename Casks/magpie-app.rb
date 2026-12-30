cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8052"
  sha256 arm:   "1f19d7f25ba26e3cfc171a90f73036b2602883cf69df961b19f012e155a183de",
         intel: "1f58349023a94901d05d49c24d681eaa430fec75715bf11e19535709efca6ce6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
