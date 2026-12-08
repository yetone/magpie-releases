cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5975"
  sha256 arm:   "74312d4c3b4ff766793265223603c7e3c3901e3ece371a0a10c7dcdecdd2f43e",
         intel: "67de045cda1366c33633b28dd95379d0c80184f8b6b5ea28bd17fe298ea17426"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
