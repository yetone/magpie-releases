cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7577"
  sha256 arm:   "a1b2f1e4c4b73ca86c34d7f15d86f8ed5951a6d2512123d9fa2d074a00bf0584",
         intel: "d5a373c6b67e1b6c71364c41c6712a15a9fe358fa8539cd1670c653e59e52d8a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
