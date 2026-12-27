cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7877"
  sha256 arm:   "9fb7d15b48faa909fd2cd47760ded44144b4c4fef8a5f1c96c6feb135fd4ba63",
         intel: "c138d6656e534ba4434869864a4d1be639ecaa0c1120d8c923dc4d2067430beb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
