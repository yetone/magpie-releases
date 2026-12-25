cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7687"
  sha256 arm:   "a164c73118a2c95355c6e01245b62d9d17e862b13f6fa6ccd423d9c57e3620a7",
         intel: "ecdef2f060757994557346066d24d242a00970fc1ae2136320e5d505667709ef"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
