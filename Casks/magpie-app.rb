cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5501"
  sha256 arm:   "6a4582bb09a82689f8d5296b597bc38adcb853c0ace0cfa7977b8764c0bcb243",
         intel: "d012dde94698049e93c4e04b8c319492d5c5f8a23780e0672e93170bd8bd11ea"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
