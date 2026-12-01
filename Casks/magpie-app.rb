cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5310"
  sha256 arm:   "fd37e3c98db9bdc816082b7a8e9db5db541387920afeb237bbbd0316a5bc1643",
         intel: "5f3a614ca9e44bd29193b0892478d0fa9ced8434e5bd0adb08c9c36133f7db49"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
