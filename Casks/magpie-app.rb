cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7096"
  sha256 arm:   "7e1e785e5572816e7b973b7bd51f9f5f1afcce782814cadd6cca3479f2aa4c42",
         intel: "4a00b5371462ab2ab7c454608388efebb51b8a94ae66fa1da7f06cd3c932b6d7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
