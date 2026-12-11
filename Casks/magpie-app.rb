cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6227"
  sha256 arm:   "af8c69cbac87a8874da9fe1ac5130c003fcedd8bea80cb693323730beaad6f65",
         intel: "dfad0ef28b2ee32156f244c45246c9fab88d33b9320ecb919262e5b837a3b7ce"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
