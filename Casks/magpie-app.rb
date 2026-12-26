cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7742"
  sha256 arm:   "9ef84845f15bc0daaef5d8d021a3ca4949ae7d3991cb6e476311102600776f58",
         intel: "a14043e0e0c6733d1118ba4c1486c71dbb248ff752261657231016411983fc81"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
