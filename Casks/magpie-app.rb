cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5439"
  sha256 arm:   "edb7e53067a0152ea77b7b54566773546b21cf3f6e14d6b541a3d0e678af7b85",
         intel: "9d882aeef7e6cbf4ed1e85e63a26831f90a83f227f26a2d686d9b65df8921d18"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
