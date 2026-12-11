cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6175"
  sha256 arm:   "621641e3f6378a1dea9841cb0ff21ca87c25a6579567f714874cc999a039acea",
         intel: "9c9e7b7076c2f4bd64f776d698b265dcdd7387108d542d148165486574d6fd00"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
