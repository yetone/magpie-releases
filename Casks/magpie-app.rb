cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5957"
  sha256 arm:   "bc5a82b964677bf9ab8b799849580d8a65ea64ee1ce7ba2c89ae75ae97f66081",
         intel: "b3e1e2b7d7b07cf60090fd341fe1c01f46d1e977dc26433d1288a1428556353f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
