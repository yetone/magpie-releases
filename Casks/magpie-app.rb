cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6745"
  sha256 arm:   "066f0d8b2ebffc1147695770fccad7e724526c4f99b250fe7c188f9f3cfdf78c",
         intel: "3456fa16c544d9afbf2e3b398d97b1972648caf82dec45846d3f1f9e73f64119"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
