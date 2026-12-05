cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5707"
  sha256 arm:   "6a4851f59522e19eff4ef52b0980cd42d9c58af009fd14749d19bfd7c9c3c432",
         intel: "879d828c3e42532a4c255561a3e197c32b257c07c2c51bc500cedd5108a5b146"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
