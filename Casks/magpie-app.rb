cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7131"
  sha256 arm:   "2462076f7a33e86065604be4d612eaa20b3e08f91c98c69190b790c1af2ee786",
         intel: "a395ea2384b4cabd37c00c69d4630d73118b2a0edb444e4a0ee85311b87a889b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
