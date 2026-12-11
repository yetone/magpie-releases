cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6224"
  sha256 arm:   "f0d0fe5bd22a34bf6442cc90e05d7330bf872001a4f85cc406f253229792b616",
         intel: "ff8546f300063cde99582b491cbcae04b4ae5ef5e88a16c63e3e8c831c0ccc46"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
