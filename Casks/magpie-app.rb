cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7541"
  sha256 arm:   "1888166c45c907c53729bd0ff0fe9f96a7dd63d1d1db9d9766eb65e8e67661f2",
         intel: "6aed658aff0c58559d57b6be92acd8f7aa181496fd82287a40f11af4e63984ce"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
