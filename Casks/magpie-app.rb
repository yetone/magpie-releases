cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8016"
  sha256 arm:   "c1dbe8a7028d0f32f92078fa465d9ce0e264ba98e10d51c9665484abdd73a015",
         intel: "581f79a0771be8e8eab885a1a27809ed604ef98e83cefaf3cca2cf8d7974ef61"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
