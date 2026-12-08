cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5973"
  sha256 arm:   "f8357b58dab5af5ffabbe5566c2511465cc76ec9f60394e2b628c6e12e1d3413",
         intel: "f3f3095d091ffa0d039e0fbf9d98fbe0a0deb07d9470b3e46a061c8df480c307"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
