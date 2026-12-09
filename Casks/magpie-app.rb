cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6037"
  sha256 arm:   "02b563cd41e299347173e1f79664fb60cb1d729f5eba1a0c7460c46388e003e5",
         intel: "e845b1ffb7d617a9a11c478ff8c50327b4758c721886fe9553516b1751abda76"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
