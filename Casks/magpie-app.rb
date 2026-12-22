cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7057"
  sha256 arm:   "b53f4a515eca1ce0b4d6846ebfd6e7c019209782686e3775975c04725f44748e",
         intel: "94cde3100120a3275b9ee3f61e0d67cadd927522472233b6691db5366faa856d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
