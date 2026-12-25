cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7585"
  sha256 arm:   "b43988dd22785e3f6752fac40c0c940fbbfb8ee900af0afca13f620b8794f55e",
         intel: "871160eed80d2ef419667d3d5f6c07ec80921b8229072ce6a274f865089ee87b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
