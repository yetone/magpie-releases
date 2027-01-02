cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8247"
  sha256 arm:   "55e1bbbfb70deed705f5f439d765d410352dfdeb5345b29c097e58a8ec9829c1",
         intel: "c8046affaf6292d18c085dc48f59ce0b6a37c8ce88398aea2b51d62897bf1093"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
