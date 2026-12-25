cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7548"
  sha256 arm:   "ae2595968f7cc2e4683f978bbf49cebd9ea4c6cc38ecec7accd669831d74716c",
         intel: "2e102879789bca81163f52e7bea23991f88cebd85c3db18afcad4cd63dafe602"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
