cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5597"
  sha256 arm:   "1f36005c87aac5910e26846571c8d595f1c923b57f9fa2befc3adf0e35f72cf2",
         intel: "b2505f97cf5a2a36017316422f68e6a887ab1a6d8d21ef63e5299cd75a543aae"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
