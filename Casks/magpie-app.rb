cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6832"
  sha256 arm:   "0b9db261bdae135e8c001c468bfa95d32e87fbfc7ecc8934b8881a1166ba76c4",
         intel: "82c2419e4152758551db5ba073a7e0d741f1c57d97844359bd1d8aa0390e7b7f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
