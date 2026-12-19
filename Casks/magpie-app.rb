cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6784"
  sha256 arm:   "6bca6212143eda14fc2f823778b70ff77f69478933ca79755ccd847e5f8ef93e",
         intel: "c13577b382fe649f2d14628494a49abfeffcd01fc571e7c467c488029d647ad5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
