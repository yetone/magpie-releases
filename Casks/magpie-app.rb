cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6314"
  sha256 arm:   "13c63d95a8a4251d6d990831ada9734ec94bf45ac234588e72002f2e8f210488",
         intel: "56691765f04fbf5a6e317b0a52e2f5724770c6648d6051e0ce0603d9e283022c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
