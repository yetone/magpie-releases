cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6949"
  sha256 arm:   "42e1af7876bcc059942d8f0b67a4ae8c1e4fce027fcc4b503bcb7d3b0c0fc01d",
         intel: "d6ac38a7d40f539419ed7d35bc098d95aac0fee3f43d8334d19fc96945b122f5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
