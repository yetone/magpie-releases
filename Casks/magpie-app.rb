cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7389"
  sha256 arm:   "c847907d40e54651ec363545e173626717cf1870c35f12716c0135efb435603c",
         intel: "ec35562560edef29a4d08fcb058901c555ef56d2d10784c8dabc0336d2f82afc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
