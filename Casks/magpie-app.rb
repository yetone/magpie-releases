cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7557"
  sha256 arm:   "9e79a9ebc0ca011f4061c65d5ca257426c2b55a47cf22a6393926e140dca927a",
         intel: "ad7e0fb979fe02ab17d0585a3d3adbf27220c261974616460d4a530aa6fb14c1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
