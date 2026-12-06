cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5812"
  sha256 arm:   "ec328189d5c622b3aecf5a21d0abfd93909c994c8d427b1ef2645f39abda5d05",
         intel: "398885d499639b2a94091493c4167c149e3488303afb27308d2a63f1f47fdc17"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
