cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6158"
  sha256 arm:   "cb376361d925ff3495ee544c11f1203f58c51ecf3111739dcf7eaaa9aa3d5004",
         intel: "242e8197de88ff7891ae8807308d7440aa4023f025841e462b929d044a5bba69"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
