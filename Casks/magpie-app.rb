cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6491"
  sha256 arm:   "3dd270739e7e6099b06bcff37cc1cdaa20b99f7782f8ea1e3215bb32e4340364",
         intel: "dae6fc299d53eb7dae36eaf69dc9ce1cec4e5998ed412d9bfde136250ba084df"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
