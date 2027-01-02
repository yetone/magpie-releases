cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8266"
  sha256 arm:   "3411ed5c67fc9889d55d753593d346a834a691f49e28885350eed42fe9ebd6c1",
         intel: "763ec9d9980c7a4109d03cf900549df29dfedb11eefe67dc507bc118a845722b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
