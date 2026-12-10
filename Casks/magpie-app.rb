cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6068"
  sha256 arm:   "5d65130585930fc6ff4cef607b5dd431ab1305053d9d582f48fbb44e84967453",
         intel: "d110dd0f173eba3da2078d55f58aa060fa4f4db91f11652cdb91bad5aeb01969"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
