cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7708"
  sha256 arm:   "7e4dc2f3c83a3bed3ae476b020fa353446ae915fcb5bced35bbff27aca6a7318",
         intel: "1b73061d551d36983506f04326ed439533e76f28c0f1748255baf0726eaa9f43"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
