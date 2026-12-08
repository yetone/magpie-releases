cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5959"
  sha256 arm:   "6700b993db97ab781e028b78d686206bd9b279d5df95d37a89c93e22e15f1b17",
         intel: "4b16c6998f70bcfb8304ce224cf7c150cad958ab9ac72d7f3b37a3a1198c461f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
