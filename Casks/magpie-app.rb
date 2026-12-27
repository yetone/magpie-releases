cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7824"
  sha256 arm:   "08b4ddb384fbcfa255240a1cdb9873c65f4c9471ab0ecdcc1903485f9a734584",
         intel: "72d8008731a011117f7d7eb7bc06cc68347d81fe097b3ac3517742f5920ef475"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
