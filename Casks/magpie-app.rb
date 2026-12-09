cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6059"
  sha256 arm:   "ecdd8b82e0c8f11ae269e77acc0f15bfdfc07ca59bd83044c43af665305e0cd9",
         intel: "b4a2d534484e0b77e3195b8323a9a89ddc19222666730a373007c6bd4218f9a1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
