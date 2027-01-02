cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8282"
  sha256 arm:   "7da4d40bdd96a85701981f57ac10644cbe7ba105015c52c254d008110a598e4f",
         intel: "21e2b0efb2570bbaaad4607c2aa40be425844382b1c08a1c0439d5d7da4f3e73"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
