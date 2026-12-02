cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5443"
  sha256 arm:   "cc8998d842524e94fafaaa05cb8612b30fc72f972997cba15f2d89bc414fd98e",
         intel: "b8478b194499e8bdcf35701f1efb925abcfddd77da8d2c549dec38a14d44a235"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
