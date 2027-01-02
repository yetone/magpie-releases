cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8244"
  sha256 arm:   "741d4e32c32988822881837c0d53c0f0ba49b4fd4616ea60a5310ea63ece5f68",
         intel: "b6ba9c1542e3c14dd78a3d71d67039017c2590d34b8dc6674e55a269617fe0e3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
