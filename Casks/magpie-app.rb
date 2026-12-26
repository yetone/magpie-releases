cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7734"
  sha256 arm:   "f9a0fcf84659f72730831426e7310dcca0d8dec1f485d1968d1d6f021a273e1c",
         intel: "c6b40cb7d74762e748319b83107593b711e129182b80249339644592a5a5dee8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
