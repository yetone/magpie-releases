cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6169"
  sha256 arm:   "91640bf0f3b4980f3cbc9ecd841dc904fe1b180b9639ffa5e679c394d48e43fa",
         intel: "f0a7544e0923077775005cb99575d51a7e898ff0e3e5b3e3f94330c5543c1266"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
