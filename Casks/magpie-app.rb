cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5688"
  sha256 arm:   "c6e606d66f4bb4401d7b8caf7b0c3157ce7757d17773231371f7c3ed2a606854",
         intel: "6e952bb3e859fc9e15879884c9f6c4867899cf6a61944dd8e2846095113d4c10"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
