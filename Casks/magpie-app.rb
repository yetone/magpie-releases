cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6980"
  sha256 arm:   "a64aa2483061ee5b5db02364a463ce76bc6759ebc37c3543756eeafda39c3221",
         intel: "38b010fdc1b31d0dddaf6726640b785029152c652d313bb5d17924f1f5d38c95"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
