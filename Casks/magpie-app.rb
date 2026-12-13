cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6358"
  sha256 arm:   "ebfb74cd56e2cd0eee168ca097ace40a2a5dc40ac2f9cbca2fd7f600e914b6db",
         intel: "4226aa98ca125348c2f6f84eda5627f73abb9eaac6e880bc114de97d806b1850"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
