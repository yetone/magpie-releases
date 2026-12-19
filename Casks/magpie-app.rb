cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6739"
  sha256 arm:   "df853902ef70ca7898a4b1e076e1f699e9f9d971b80bc442b289618522a957be",
         intel: "c7532829172138a48fc0278e6bf84d7b427afbf25c9ce099c04faee9cdba8d69"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
