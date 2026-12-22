cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7073"
  sha256 arm:   "4c6691fe0dc04249863e3978f2ea983b439cc1f1bd22bfe80b4cb93be0f01878",
         intel: "63d4d245c0e78c0b8a0028f3809acb4f4c3c8aa95566de3ca02133d106887b22"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
