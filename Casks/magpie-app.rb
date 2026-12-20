cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6885"
  sha256 arm:   "94fcffb24552cad86243020b26038b2fc2d58bc5d66b840baa82ee61c0c95456",
         intel: "d08e4bc9ff251a73f5fcc879aa0366d2d07c7ca7b2ea7143935d4c2c93fa89df"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
