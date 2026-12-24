cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7446"
  sha256 arm:   "d63ec4dbef83c1d0fd2402739a03f1fbaefdef4941563e492dac6e9af95cc1d3",
         intel: "25cb709a521474e713f0fb36f24c30e3ba23bb927e9f477bc3023e4b3d9c0837"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
