cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6467"
  sha256 arm:   "e1a1481a2bb853259b95e81b4d756c2f087a01d85965736397dcb0d5ae20c97a",
         intel: "4b6cde00efa597f997d4b0ba64ed47f84c654613b38e9990574420c3dc7aa7cd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
