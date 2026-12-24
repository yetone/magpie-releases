cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7314"
  sha256 arm:   "f6233d7452c019109f6e777c5a932da64cf95e90c8b31051afb8e1b3bb80d5f2",
         intel: "bdaf14c3f954ca59a779d497c49c58020b5e40e5b9df42eafd582caca8781769"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
