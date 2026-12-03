cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5467"
  sha256 arm:   "9b14748752a723759aa90803a016db5912931edefa08e533f9a12cd2f5864e54",
         intel: "654bc6903dfb36b3416f804a7601eedc2b799d9186fbb0ace0618a618c2af653"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
