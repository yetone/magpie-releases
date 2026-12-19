cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6735"
  sha256 arm:   "fbae510a10162cdaa1115fb3068ad0bfcb433c8ba10334d1bd0cf36ab081be8e",
         intel: "02008c9623a305942c2bb64a3699e8c4dbd966f3ed24acffc794e2cd3dbbc6d2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
