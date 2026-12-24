cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7321"
  sha256 arm:   "b8978773bdc137c9864190e2ecad2cd70d2917e1155c17d44db4d5831ec9c903",
         intel: "feb9fd2923bdc26fabeed7293246c1ee4b1ff8e7d482d417129cff11f3084b1d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
