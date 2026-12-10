cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6137"
  sha256 arm:   "2f712b48ce3dce9d165ecfd21b411402363cba93562010e2f8c94c13d7e32515",
         intel: "9413b7c6dfdf01f0c5ae0479c0868880ab09513239730fabf1c76a6131f9c1b4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
