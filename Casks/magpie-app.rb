cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6599"
  sha256 arm:   "f4ea1cac69e9003d76f84e6b4455abdbf1532ada2fd523239a824d6dc3d59531",
         intel: "895a638e3bdfe24d770abf2b468306d21d29970a77e2c6d18eafd2ae800f14c4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
