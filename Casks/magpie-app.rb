cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8087"
  sha256 arm:   "e96e0d4ec724d62439adbebe157a6ed6b4cf91b8c242f92c738c54a509294304",
         intel: "4c00eecd927f4e6527ec0e5a4bc751dd521658e715932e4860c842a7de1a1766"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
