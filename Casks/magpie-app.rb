cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6243"
  sha256 arm:   "834312aff714eedb6c430a6de9c40769c2622a307449e02a7f45633b0f44533a",
         intel: "f3998787fa3d9ecf92e7aeedbe886ffccb83e91023261f42eaa69d51dd44dd4c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
