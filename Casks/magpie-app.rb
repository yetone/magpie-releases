cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7426"
  sha256 arm:   "3875b8627d6f389cb4ce97c894f2d4d25cdceb642d50631a2964aa1c06260e74",
         intel: "d180ab8e57573cec6cdcb30fd942e088bd8291462797871314f5f6ebfbc279d1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
