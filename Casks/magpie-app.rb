cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6425"
  sha256 arm:   "da94af71d7cdb190fa412c05a7d9e0dcf86266f9970fd17f47a60dedddcca9cf",
         intel: "605e0a18b6fc1d180421652150f39d338a22493e66a1ffcb4e9188cda4fcd31a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
