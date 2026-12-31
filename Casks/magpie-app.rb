cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8144"
  sha256 arm:   "18624a0c89976f3a1439caae5a2cc25877e88abd9cea7cb3aef14573942bb9b6",
         intel: "1c4363f04fd0df36b6067fbdcc189c0505f9b4aecf76bcefb22e8d3e6e4d7b99"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
