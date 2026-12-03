cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5557"
  sha256 arm:   "69d4ff87606f8e7c1a833ad66fd7097768890aa278da25af32269c926411aad3",
         intel: "e738fd39d880d19642718bb7e4fce5b672ada15bd0dbe1f9d3082dd642b35839"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
