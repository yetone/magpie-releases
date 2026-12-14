cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6486"
  sha256 arm:   "3a70c04a18571287dd1bb234b1d92c873fe592c6919b77da4b03086dfc367ca5",
         intel: "f542b3ad297ae860389709feb948a3989dda3e5c92a9137559bcaca7a023dca8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
