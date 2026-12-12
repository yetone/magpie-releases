cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6313"
  sha256 arm:   "e0da03130819db552165a679f10db19e8eaabf4e5fdea1f7b0bafe6b546fdd51",
         intel: "0bfb1a9046f666d9a33c9cf30fe2d57f0b0df7153b818146cdb9c0fd69ac71d2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
