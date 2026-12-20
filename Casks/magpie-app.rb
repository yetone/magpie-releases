cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6951"
  sha256 arm:   "8a71d35e70884e66ac9f74d0b1f4ffa83d6e53c0cb98410b6bbc27510a652371",
         intel: "17a7765e8d9c5daf1307674550e49f65676a9eae51a4cb4c36ab41597805c062"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
