cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7387"
  sha256 arm:   "24ca05828f230c30581eaada8c2ac56a101e9ca97460fab11b9d356e0c508fec",
         intel: "5d500da209505001a128c9f4f069655b3f5b4070f81d67f4c2ccee36675c977c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
