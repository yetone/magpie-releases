cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5569"
  sha256 arm:   "25c84e44b7dac35797fff7f81071c27af0b0aa25cec055b8d91e74625442d318",
         intel: "2a39cf5a020e8b004709a0edceb3caa2120a6b6031a84c0c523b1e67f56675bf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
