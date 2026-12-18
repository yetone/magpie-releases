cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6652"
  sha256 arm:   "4ead5a3739099953b6d71df36569bb78cbb9913b4ef95ad6510541b4e04d3798",
         intel: "e0b946821a568c4109cf781abcd5508a200dfe6fc62d3dbeeb6c9242c917048e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
