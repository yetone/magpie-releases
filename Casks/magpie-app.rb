cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7093"
  sha256 arm:   "c4859e12eda2caefe54a6254d50df4775eec9a50802d014871c8e2a2126c3529",
         intel: "d6e8e9d44038f33f05860b18f5edf413808651454e24f4b40b2cd80045d9c959"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
