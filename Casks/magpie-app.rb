cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5612"
  sha256 arm:   "a8b744faf045fe34c6be36f83f0e417761eec205cb7c694f1972afdf19b565a4",
         intel: "3276138f841de3dcd60568d982bb8a01291a1a02ddb72a64c5f9c28c55dbc0d3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
