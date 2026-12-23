cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7197"
  sha256 arm:   "6f041ee1bb4126a511f9759733c8455c269a0006e1cbfcb86606568d5d1b12d2",
         intel: "09e803fe9faac2ce9ceeb54a90e6a2c7a77352f9065a7ad11169fa54c6a5de55"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
