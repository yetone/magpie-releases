cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6184"
  sha256 arm:   "996893982633906c4115f88e8e9148cec9bfbf3074adfe1a1bc28574622a61d1",
         intel: "9311b4bea00d57496816e025ef405beb874d8b18571311cd6aa4f2b2d7c6cccb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
