cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5604"
  sha256 arm:   "7b2cf7e6f1838ab78e58434a88991c866c70ac55bebd9ced179f95acbef8054e",
         intel: "9b203821c86dba9b9593922b667bb86aa2b73a01d75a12aca6caba347d197e74"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
