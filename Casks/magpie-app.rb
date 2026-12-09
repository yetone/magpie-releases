cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6052"
  sha256 arm:   "d81f82a190a1526476a420ebe265e0abf188c8ba4d9ed4c862f22b9ecae486fe",
         intel: "56f18407c449e240006656d19d3331b8a14f454fa43c2a46e197c3ae50114283"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
