cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6743"
  sha256 arm:   "43ec5119760e1990ccf41e1a72e74af94c8bbb959c3d9c1f41a415cce228d527",
         intel: "db2e292ddb7259ffdcea1f5eef545005598d1c22c6fba7e359ce71b3ecf97e41"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
