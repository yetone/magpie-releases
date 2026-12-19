cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6797"
  sha256 arm:   "d137b71d99875c55541db91c70854e19f2047299b3bbad49f078c6802b02ca40",
         intel: "3c7aaa973bbf0c880f754c66c0b6ac8ed3f0c097ca17529529a9842fe7198263"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
