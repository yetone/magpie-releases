cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7302"
  sha256 arm:   "83c7c3b29145fb119adcd9a05474108fb5a87cc98e27f3e7131e254443eec82f",
         intel: "4e80977984bc611443697d09456b74034c28fe845eb1349ce62d779329ae7812"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
