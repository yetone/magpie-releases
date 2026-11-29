cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5129"
  sha256 arm:   "5b03cb5762564a192a0638ae9b1afc03cba748574fc54469b413585c116df5a7",
         intel: "39118d8a63134e324170a8bc17326355e9110f3c39a0f25151d4028ed41a4572"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
