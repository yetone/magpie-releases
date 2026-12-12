cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6290"
  sha256 arm:   "c6c645cc09d85845cb19b7efca2be66b6deb48a1356938d5e3074440b3aa335f",
         intel: "2a0ea47d1d6cf9eaf5fd3e1ca2c8aa5ac9458c85b49d9b805ec36414b9e8010f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
