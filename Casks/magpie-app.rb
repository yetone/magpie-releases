cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6403"
  sha256 arm:   "5b77258553343d94a97a5ab6a5c2c886f4cda4a9aee00c8968539e97707cbbd5",
         intel: "faa122adb8509c942229c173915e66579cf58e58baf2090cc532a997a8280a40"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
