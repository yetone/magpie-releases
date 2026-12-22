cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7044"
  sha256 arm:   "4a8b5c9621c576dde2c80551aed4839afbae7ebafbb3328826322ea2eaf6ee3a",
         intel: "fb482badf4b6e3e7f6c49c159a123798bf47a11479952041b67ae0d33727af1f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
