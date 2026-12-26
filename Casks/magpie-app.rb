cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7771"
  sha256 arm:   "f4b4a4dbd3d2f30544a3d57c04aeb55126ad8dd48de4e49955f9b342c22b0887",
         intel: "f4f0c24a418b86d81657f3d507d4335b3d42127afc9b76feb102216d25014bbd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
