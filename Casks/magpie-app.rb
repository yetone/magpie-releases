cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6288"
  sha256 arm:   "32e5b6ea0d204da37b5801d7d83bcc80050a798ac47d0d09376ded573c998493",
         intel: "e8ab8eea2147c41725d233397680b164928b520e8312922d56a19b83eed50868"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
