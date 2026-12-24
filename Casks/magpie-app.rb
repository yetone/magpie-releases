cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7486"
  sha256 arm:   "aff1ab3df1c0290f91331928013880d2cec0e8ddccec911127aab30952aaee61",
         intel: "5474660183ba33d10854569c53710a987823dca14f71b7afe439b78826dead0e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
