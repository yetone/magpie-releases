cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8209"
  sha256 arm:   "a39b8b95a7dfd956075a9924f821e4347ba8d153a107f3333ba02e937a44f3aa",
         intel: "3697d5c54408f4e4ae1f6007a1822e2e9e4a1bf43324cceec3936111af283d97"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
