cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5141"
  sha256 arm:   "e7109e76aab43b4350cd9549adcce2efc757c27ebd70ca290344029456230ef6",
         intel: "df9e5b6973fd885e2d9b3bc3caeb2071a3bf329940d104af446d38cb11b70d41"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
