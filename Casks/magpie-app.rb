cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5999"
  sha256 arm:   "4c639544e72b64db73d4c055119fa8f04fe326fb9fdce99a890790d9c0b27884",
         intel: "0ae867b392c2eba213eb7fefc337767badc5d0be9621f8ea49ced6b274442932"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
