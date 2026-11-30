cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5192"
  sha256 arm:   "caaad05de918b95a24a82b4d6c35f1b8d4a0c964af67d3d60aacfa2b983db101",
         intel: "3370c2c87981ba511b65b913d35794562ea8d29bd278d83d4206c4109f1fac40"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
