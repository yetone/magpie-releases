cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7186"
  sha256 arm:   "0c2064321d1ebc205ea94f2881480499e9d7b1e6d718984b658cae70c3e4c5a9",
         intel: "e63a079fa045a98d17906e355fcae9a35f311f6ca706e38e6dc3089cc1108125"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
