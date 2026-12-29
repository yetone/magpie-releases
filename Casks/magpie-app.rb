cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7962"
  sha256 arm:   "4cbd9c337ac904aa3ecc8fcda997e3cf4538545b6e57eb3fef40948b8d849828",
         intel: "0218cc2b97489c0da882c5a024889a8038c28a6b700d2fe8dc9ab6a07da043db"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
