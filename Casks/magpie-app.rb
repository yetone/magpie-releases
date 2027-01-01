cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8222"
  sha256 arm:   "c378fa5c82877bda13b06a4f3f1f82a1307c402097492b9708f3f259199ec215",
         intel: "14699a1b9a058793985d1f0e2379a8e60147ccf079dfb61a6fd392089558702f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
