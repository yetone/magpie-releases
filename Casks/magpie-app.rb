cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5156"
  sha256 arm:   "1ec74e30fb1fb99741e3c158f9c877ccc3bfa60fb36d158e34a19a99f20820d4",
         intel: "cfdf690569be088eedfb27baac4e53293317191cbc86a540b022517cd9ee3fdc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
