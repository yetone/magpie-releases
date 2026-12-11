cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6205"
  sha256 arm:   "580e3df889563040bbb98622248ed0d348e8291af7931d4edcb8590a0a0248db",
         intel: "23b6718ff76d5e21e5f53a9ff1781d5e42ec8dc78e09017e0bfda4f4f88c8fb8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
