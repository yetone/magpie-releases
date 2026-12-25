cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7681"
  sha256 arm:   "fb3106200fc1d8bbd7e16eb71644aea5a0cd2b1b9a51425f67839bd22f8e81cc",
         intel: "4330f55cb5f0f07b187078563da4a48732b7f29391188d198f88543c7b48ccae"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
