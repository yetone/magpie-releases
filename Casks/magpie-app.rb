cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5703"
  sha256 arm:   "c1ed16fbf211ee787636fdf9031b0d557e33914fb9e96cb68945b1f942a6eec7",
         intel: "21311ff929e6c5bb165906c0dc525d8747dd267ad90e9ebe51a4da4ba76d8dcd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
