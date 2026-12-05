cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5736"
  sha256 arm:   "65c96375677865d8042d99c49ab28024edc38509ec08e847056d7665490b0391",
         intel: "9e86a8bdabfe7b49eee49331a78a551e4440d3d213fdc0a8da62a9a5abb7d02d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
