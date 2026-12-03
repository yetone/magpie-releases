cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5510"
  sha256 arm:   "c9f5642fb33ae161860388e2242bb6fcb65967fe02875c27114c14285157b557",
         intel: "1fe791e65ac462608f8c3bf3a580426c54d6046d41a364730896564f65609874"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
