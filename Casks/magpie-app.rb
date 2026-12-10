cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6118"
  sha256 arm:   "c4e5fa8c697df4f16b5ac6c81cb2a812084bfac2755778412656241d89cea7ea",
         intel: "1c4b401e34c07198ccf1bca9a2bfe039a0b0202c02c1937d2f86323921e3f6fd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
