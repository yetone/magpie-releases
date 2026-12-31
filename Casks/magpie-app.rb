cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8124"
  sha256 arm:   "61515cccc7823dd250c2e599bbae692a77d7f4e03cf7f5a7660c02f92d97d866",
         intel: "f73e28dffa4b57f7fc682b48b0011c61cca65ea9117fcbf566cfe29f6e1008c3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
