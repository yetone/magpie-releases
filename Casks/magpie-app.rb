cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5646"
  sha256 arm:   "15d8e3b4784ef31deb866e195c734c568fab987e7b29c6ad3c7a6928a1e581b2",
         intel: "a1c7cde6271db76f76b3d31f3bac601bece3c85fbafdbbe2296744d969e4d8f1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
