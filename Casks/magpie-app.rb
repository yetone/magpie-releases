cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5583"
  sha256 arm:   "d5a654e483cebe422c40e4c30ea166e1833f8a79edfbbee4660edd6ac5987ce5",
         intel: "c1a3fceee6bf970a5fd895fba099a9059f3a0e5e2e9e5cbfcc3e284cccab19da"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
