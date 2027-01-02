cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8246"
  sha256 arm:   "302dcf3459eec5b40929d7719121fc0451176c8bded9c6c93a24ab89f2a77678",
         intel: "8e861c28f6f8ccc66dff8f5113be976878ede5a3d860e3b8bd68334ec39f3172"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
