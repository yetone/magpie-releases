cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5233"
  sha256 arm:   "62e87fc2b5281b89405bc739a581dafc9b075003cf1becd2610a0712661c8b41",
         intel: "c9b0a152308d436a081c79e7de456b5bc9cee880fd9d039071fef83e2e1b9433"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
