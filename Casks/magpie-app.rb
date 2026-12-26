cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7724"
  sha256 arm:   "0257b5521d2972ff94ce9d2b785b3fb33f5e2a8670c61c43d204e691139338ed",
         intel: "7b284891e3f1dd29411b48450377341ec61e4b155b59ad7b98de22e5727f27a2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
