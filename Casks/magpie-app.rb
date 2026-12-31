cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8118"
  sha256 arm:   "e930c8ab0960feb154ed20040d907a61bef7c7e94c9f515d67ec23dbd6ccd4ec",
         intel: "95e35ef5c0f31b1adb1034df5d6c5aca5b499c91a8c72463b18af57f9b343fef"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
