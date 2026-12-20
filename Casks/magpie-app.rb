cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6926"
  sha256 arm:   "5e4d6086c33585147c6c6bea8a20801f9aa43cfd8fe610ea987769cfd6d784bc",
         intel: "6d4eb96d881d0a2d0ad519be493f8e2323bdf54d8cc05450a5589a485f6fe165"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
