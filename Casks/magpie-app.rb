cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6529"
  sha256 arm:   "1a7fe6ba3dc2d945ce5969df45291bec3d32a2f8148328761e99d7fa7cc94628",
         intel: "a7b07f4530416baf36d48aaf08f57b66c065a26b1e3dc04075f288774efe05b6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
