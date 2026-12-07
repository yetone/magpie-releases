cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5876"
  sha256 arm:   "6840a5e6021c710227d71903c355caac79ff98dbffbdb7c9dafe3bff449d88e9",
         intel: "de6c0113738f97a2d6e0ed2b8c0abf648575635384a112e63bc2979c7917aab4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
