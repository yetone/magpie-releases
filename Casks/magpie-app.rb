cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6993"
  sha256 arm:   "f145158f20048925b72f9b7e417a144b62fdd346d36f338464440ac180fab7a1",
         intel: "e256dc535862a16ad754828f86fdf6fd1f95ed448e3ea74692264c3366fa525c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
