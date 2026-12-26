cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7747"
  sha256 arm:   "1a57b7a54fbea3d3ce4dbd0485fa2dabe70989870584802a8b22841b26b02c37",
         intel: "ca0bde2bde836c7e2f68a756b9bde07e31fc27a2cf96a603065c49cbf9000a0f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
