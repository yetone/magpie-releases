cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5380"
  sha256 arm:   "1a9cae46c84f762447cee2f0c6e35638890ac05c713912df9b6dcdb35174a520",
         intel: "be39c8a8bbe4e5702dad32f5a5ceedfbebccb62c0b1a586d698104fcd8761a3f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
