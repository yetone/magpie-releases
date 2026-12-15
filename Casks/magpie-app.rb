cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6564"
  sha256 arm:   "4ba1d13eacd81e1b4747c95b2f200fde1f267265c4eacccb44e4336aec6875b2",
         intel: "7a4be70599fa04540565a415ffd1549ee3a5602db6d3a1ace081d39a1362550d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
