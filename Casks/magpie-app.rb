cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7135"
  sha256 arm:   "1457071c85d1a920017df75fe3a60a76b7900aab169788cff42f392470549543",
         intel: "db925bd39d546abd839507be1ade700da113122d5c86a40ac5ba8f953d01b122"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
