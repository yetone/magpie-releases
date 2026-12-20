cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6868"
  sha256 arm:   "aeff2d1ff2d5acaab1a8410844362f70cdf93570e8de9016d21c4346382ff1bb",
         intel: "f12c904c1ae8747857320ffb2d8869a737bf89d959a4f98856e48c73260edfc5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
