cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5234"
  sha256 arm:   "499976e16fe083527e7166e9c3d5e72d9aa1cfedeb2d0c45d85bf58ee04398d8",
         intel: "8ef862e7fca242faf05944a8d967eabc9b1256fda4ffc1991c95f1e048a4b823"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
