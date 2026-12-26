cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7733"
  sha256 arm:   "509a0f9d09328f27250590374f8aedea140c23ce617fcbf1c2b15e0abee51729",
         intel: "a75061311d371edee4931babf424cd0bdbcb7d24a13cc1d1214452626af77eb3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
