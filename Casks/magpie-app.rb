cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6160"
  sha256 arm:   "7d747723358cfb651d0e2f60085611cfd19d5c4edecfd72c45250db0367819d2",
         intel: "91f0d0887a6899adb399adb95a115ceffa8cd5cbd2adcf3fcdec6ba5cee531ee"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
