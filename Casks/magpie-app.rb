cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5434"
  sha256 arm:   "6609f07d541acb4c1de3d78da246d48984823a7afbcbc634520958b288c3e500",
         intel: "0264c88464d7195463efb8fd24886cdfbe14e067f4fb9481569ed9d0bcfbc6f6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
