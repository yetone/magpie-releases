cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6042"
  sha256 arm:   "091fb3225c607e86bc61737f9d320c198e8ab048e0296fc2ee7943c3cb76ac05",
         intel: "015b690a4f21ba25462dadfb877dbc463e2ba4b366289b9c96835ef506883688"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
