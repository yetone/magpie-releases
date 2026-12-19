cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6783"
  sha256 arm:   "904809a4a203017b4c88ed55ddffccfc86e274be486e7aa51a442425584db7fd",
         intel: "ac9923759664b40dbeb4200573bc64a8f8003c1bfa101a080a781b172cc2d2f2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
