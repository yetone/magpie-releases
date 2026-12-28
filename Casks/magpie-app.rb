cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7930"
  sha256 arm:   "c8e8026762ca8f72e694f4445b2e33df77e55e751623f560cf46059b678d6b9e",
         intel: "03d15d1ce7de96c2797af76a9b529045d4b02453799a91f5632febbca960a2d8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
