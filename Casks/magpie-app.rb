cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7196"
  sha256 arm:   "ac2585817f0392ac7b5f477af90d4c1d2e8c30def328402827a7eb8ae4bf5e9a",
         intel: "81f2fc23910f7992f6b680ede54e8c41abc0843846a250826ef7e09d633815c0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
