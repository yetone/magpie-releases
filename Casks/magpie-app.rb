cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6872"
  sha256 arm:   "e6c4d2c024872d3d42b0f03f9530d237cf71fb8626bfb9a47e74432a4f119068",
         intel: "58e2de96c6666b323094a9d59ae75666e29ab15bb80e4adb68e722e6744e9ebb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
