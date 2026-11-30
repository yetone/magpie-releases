cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5218"
  sha256 arm:   "23a20a53914873bc33666cbd1f0255af037d0f39d420011295f64cfdc4e0f637",
         intel: "e00125d777ed53adf34c5c3191d38164fb740f3dd16cb04ccf7017e28287e22d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
