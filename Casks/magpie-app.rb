cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5127"
  sha256 arm:   "7a8c8995728dc60116fa910a3d664256bf87f01942bc839bf98289b0ee1c0a2c",
         intel: "b4f809bb153f66e2bcec5a516fd8cd021d2b83c50fe7cd76beb4d44674cf1189"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
