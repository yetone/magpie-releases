cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8001"
  sha256 arm:   "5bc3d6f80dffe5ee641839c8d3b096d3765a63f197b76c871da50c368a44d6da",
         intel: "c86d68d03b9a48c56b38e3d9f25d1a703f50e6e96545172f7f1c78ec59e5af31"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
