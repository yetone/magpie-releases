cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7133"
  sha256 arm:   "04f0ff7ac64b6fc7c61d1bae048d00d8183010abb7748e762c309403175ee8e4",
         intel: "4cd1eae056258309c28f688ac6683a23efab453f3fa1d612d307a5cea96476a8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
