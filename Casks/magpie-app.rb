cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7002"
  sha256 arm:   "16ec1051098737fd8280938b778d4c1cb3a8abbb3e4e2c46f5b24203b90fc5e9",
         intel: "22531bd09cef200b82f3dac536fd7b02e4b52c1e092ab686cf8e2472cfa78f5b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
