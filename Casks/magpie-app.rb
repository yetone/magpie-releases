cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7767"
  sha256 arm:   "f8f63c6f7e12e7145de30845fa123e6ac040ba1ed54256bc90304efb071487dc",
         intel: "8ae2d1aacd3030fa0385a32306cbc24ca2bd13032395e7cd02ebfd158e7b1b2d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
