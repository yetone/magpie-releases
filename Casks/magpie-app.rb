cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6384"
  sha256 arm:   "e83353a5fb41813aa68a023b1c03b29cb0ab2741e337fa8a3d3634ddc8e6d587",
         intel: "3610b7463f395189c446e288f0fe93e4a23aa073ba296edc75f74a7e30947335"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
