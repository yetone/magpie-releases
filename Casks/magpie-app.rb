cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5890"
  sha256 arm:   "1611a402952a33fd4a05b3b042ff2dce8e16a87ac31a9bd3d181672abf5477d3",
         intel: "83af6a43ebc657cbcadd5a5156fddba2a073fa1df4f209ba3f4d8eb3acccef32"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
