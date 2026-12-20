cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6861"
  sha256 arm:   "0556a272089c2172b9ac14c92f6cbfd15f3de622b006b73856591899951dd710",
         intel: "88c88b0f158a0bfcfa440fd538749793b9e4ba22a8910e493753b29d73d3ae99"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
