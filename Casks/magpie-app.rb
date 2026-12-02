cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5441"
  sha256 arm:   "191dc50a6ed0c85dbdf4a44e17e015aded8351dccb01e547369d84f3f9357d6b",
         intel: "09141e2afc06846d4b4071f9bda155b02c9754bca9a04507f9406edb31bb2549"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
