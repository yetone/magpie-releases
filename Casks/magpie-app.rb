cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7788"
  sha256 arm:   "885ef39a3fcb2a60df6fc3e5129c3eb46b74d3707395e03fee90146f4a8fe8f8",
         intel: "b10d6bc52dccbc0df5aa0a197a2ad677d37f67de96ff1b888dee928353538f0d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
