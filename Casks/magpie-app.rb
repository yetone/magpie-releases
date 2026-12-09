cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6043"
  sha256 arm:   "1f8927d09b4f32af9b731ea9bea249b8f816dc4f573348fa63d6f9d2f380e54e",
         intel: "57226257633f217942d44fcf8b7a8c2c2eb1bf1aed3d73dd1f6369cdda33bac2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
