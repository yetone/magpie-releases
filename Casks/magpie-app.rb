cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5346"
  sha256 arm:   "2a55eac6c0958076b458aa7934f2efc6211b1235103c4be01bd0aa2883c74bdc",
         intel: "e6258da6a4ec0acee737b1e70b3d991747d0ae7fe1c9672751bc490a95a7f21b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
