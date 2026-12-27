cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7860"
  sha256 arm:   "2dc78dd8d345e840fd62317e0825c946429df3301fa52af8f714e9b8f57fc1c4",
         intel: "57c9c1aa59991208a7a86eb383a9f46dd618af0447cd0ccbb899e5dcdaa210a3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
