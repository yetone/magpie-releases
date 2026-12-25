cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7629"
  sha256 arm:   "379fb380e78cc456b99fb3881a181b1130e5978e84bdc3c8c997914883379114",
         intel: "70ce42214ecf5eb6787c6a65cf5387d3c64b94e3c0e01d4ab2adfb7289d08514"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
