cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7987"
  sha256 arm:   "abcabdee78b0a3646998bedd58bba44706a89c2599cb3217794121a71dcc879a",
         intel: "a9ca6f3eaa9058c6b76136e6160487e3f0aa778bcadf73cfcfb1f0878f21d7fc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
