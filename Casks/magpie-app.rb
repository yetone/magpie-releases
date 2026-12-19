cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6807"
  sha256 arm:   "2241475f771518fae557a2bc19e014a85fade4d5117fcf1b0ef14838eaf5230f",
         intel: "93383e3b8c776b9063a44344bc23eaa89de097f45091cb9968756597082e0c35"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
