cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6281"
  sha256 arm:   "9fed97a760fed360c9e76171f5d1ec246886163c66c95eebaec0876b2ccdd43c",
         intel: "28738957986adfc68c411c6e86bd52433bc1156c5ad6de89ed21570a52e5eb0b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
