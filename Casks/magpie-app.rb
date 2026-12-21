cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6998"
  sha256 arm:   "78c2846608437d0566b949691ecb85678c00b729f595ebf0cc65c12c67d84518",
         intel: "7d2fc055f61aa07f01d57262bec123edc4f4948324525a6699faf5e32f7757f2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
