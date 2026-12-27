cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7855"
  sha256 arm:   "24dc8d3a86f0f7cf934705f2f2b6327e9967cf9490e3ad28bcef7d0e4e33f886",
         intel: "1f244f77dfbee4ad615451a554240010958017259679f150c934cc79d6b0c97e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
