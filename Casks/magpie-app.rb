cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7054"
  sha256 arm:   "708d1277c8bcffdaf3edd28ed3b18fe46b8eee79bcc3ed03116c3f33ac6a7b48",
         intel: "8a334d1f318e9dcc64694990a22703030b477f87000ef1f84b0397c043c7544d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
