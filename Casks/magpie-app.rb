cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6422"
  sha256 arm:   "eb2052bf41d98e4639eefe9457d48d5e236cf3adada4a679bb3a8c0344127ee4",
         intel: "87d2f32c0eaee404ba9971f9984b98e6362de16f9215c3bf93af01593a6d9dee"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
