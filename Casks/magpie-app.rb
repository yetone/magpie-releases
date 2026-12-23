cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7187"
  sha256 arm:   "40f1aaddeed29ad0d773b6e70036383566f1cac7642cfd9be7b033ebea978d26",
         intel: "aad1a7916191a12b479b34dd6a81bc28aed3d910ba5ac5db660dd69ffb340b23"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
