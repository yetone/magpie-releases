cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7310"
  sha256 arm:   "807fd2bb71017a76b26b68022edcfb61458f0ca17e230ef1ec8ff8686999ecd5",
         intel: "72ba29cddb6cafdd15f70b4696fae89a8dbe2fc2be65bce6d168ff22cb1bc4ac"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
