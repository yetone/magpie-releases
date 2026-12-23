cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7211"
  sha256 arm:   "0428d29f78846b3b1944092c48cff984f315c9187cb277403b1e7167681f1357",
         intel: "7f810acb08e51a8824d63c89db838ff2c2cfca3d9c0436bf435e3e18eabf7f7c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
