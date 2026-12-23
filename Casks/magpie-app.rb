cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7273"
  sha256 arm:   "f98f917223425e6ff8c755e3f655a817b524744686b312a7cd509176a8bea6de",
         intel: "fa14be3aa8ebdba50de5728466eec9f54255201afd7f85cf8a414099b7f569b2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
