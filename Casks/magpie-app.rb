cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6667"
  sha256 arm:   "d6287cc6670f7ac64e734354bbf35356689085285385fb9cf375e30bc970204c",
         intel: "fd942017fa776dac66911a6f52df6aecd88cac340386275a398df862e75501fa"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
