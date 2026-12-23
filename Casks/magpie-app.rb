cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7137"
  sha256 arm:   "0da5bab641bef676aa62bebb32a42bd4544590f0cca1600c117d6ef423443c0f",
         intel: "0c1e4389e62fcb556472ea28c234aa2773448315534228ea786fa81063c87b2e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
