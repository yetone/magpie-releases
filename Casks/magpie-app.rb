cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5440"
  sha256 arm:   "68a7b70becee57194a6b3da0a618e985b4d1e43ead2d007c2614c8276af67f32",
         intel: "ee89b91dff7c4ace7c027fadfa6b1de7023118f6e15fb2ca2e662be0fc7b0d38"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
