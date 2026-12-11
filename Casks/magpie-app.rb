cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6173"
  sha256 arm:   "26fb59386f00e7d8511203e49592351023dd31859ce1e744a479602dfb7036f3",
         intel: "023683f926b1c4f41b14e18ca3d32680a9789c7bdf650183971dabf3ab5c377c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
