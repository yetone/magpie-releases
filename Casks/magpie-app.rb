cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5765"
  sha256 arm:   "5aedeb1b850604155991bc80fe5ee75c60b5aef7ca88e34e666145b171300599",
         intel: "3a7592550358b230120f53c86820d2e320023d53ba5b903e72d4f3c2b34a4310"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
