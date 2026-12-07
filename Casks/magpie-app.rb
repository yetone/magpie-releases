cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5866"
  sha256 arm:   "40bdae3d37fba6c107c6db8bb3638d298df20afd00bd35cfa7ab0ed1a75e6bbb",
         intel: "14ea7744d0a56c6a0464f52e2af8645e3ed37cb2878d12e7f96160b0cd1d338b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
