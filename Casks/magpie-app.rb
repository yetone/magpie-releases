cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7643"
  sha256 arm:   "493fb4721affb79d3d1f640f9aa5140cc0f087fea4198a8b1c31be2020205e2f",
         intel: "28c10259704a170de61ce5e1855fe58e3431e517fab006684ffbdb5af14f0422"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
