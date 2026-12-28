cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7902"
  sha256 arm:   "ac6855694ffcde5a073bd360a3014ffb5d7500692e4b04223882d145c77af15c",
         intel: "6497b28225c24069618f0b7c65458ac629ab8a60b351dbed6f03527422da5784"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
