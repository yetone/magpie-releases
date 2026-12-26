cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7789"
  sha256 arm:   "eab3f4b40e9576fe170c351ba10558472e7d791351c6ac8f43fa18805edef679",
         intel: "22114e603db089ec954113b521fae7594e817feea366e4eef784afc790e37092"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
