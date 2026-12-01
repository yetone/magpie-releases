cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5322"
  sha256 arm:   "5b455f9f597bfa74cd0645f926c21de2f4f58c5317c4960fbcc088bfe5e015e5",
         intel: "3e84e7a4dad9797af3daf70ceb03c61e4d14e4f94b1891830dd1bb33779a12c8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
