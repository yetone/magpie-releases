cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7982"
  sha256 arm:   "99402c93068e1900a02e8c75d97baee95c10ebb5da36c59b5943aedbb2e85566",
         intel: "ef37923ee91a37c962a2d26cabc687740cd866811e4fd2d9509341f116a960f4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
