cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8155"
  sha256 arm:   "a870d434a2533863fb99a5a5c8d0bc4e86495bc1a2cf21307e4ce5033a9a2e94",
         intel: "82f00867a1cfce699751de75c851c07491bcd1f7c731ac8e7705df5b08d52ef1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
