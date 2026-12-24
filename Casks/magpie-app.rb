cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7380"
  sha256 arm:   "200e0ced21cc22d30e3249962393d60f4a1230150d2b1b526513f814a9bebd96",
         intel: "65350f498fd367a0332aa13d4dbafc561af1ff0e0ce4856e44c98baef811133c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
