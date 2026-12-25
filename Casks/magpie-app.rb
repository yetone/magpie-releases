cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7656"
  sha256 arm:   "fc61eb44621bd9ef7678675b295480e23139a59dc31e211a40b2cf857632bca7",
         intel: "76be60d893fb6f8da8163d1c3a1dfe504727fb5487b49f3179d55fad99473f95"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
