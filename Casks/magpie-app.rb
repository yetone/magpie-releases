cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7298"
  sha256 arm:   "1305d664a69f7f79e4a77940a19fd9840b4e1c75652a77bd15d6c97163b5cea8",
         intel: "ce9008e9ce1614fca8807ee01c550564573f1d5668eacf6378af5c998c374ab3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
