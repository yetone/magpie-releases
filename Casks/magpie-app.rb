cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6226"
  sha256 arm:   "e5e2165ab333f9508d38ef1ac735484effe2600a979881c281f773a4b9b39177",
         intel: "4034b89c72d20d0692ccc97a1e1f2943d07d1d5811c475a18e1a988c8419258e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
