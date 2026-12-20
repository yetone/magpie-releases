cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6917"
  sha256 arm:   "43d6dedc560ce8090b6743cf367c9ded5334fbe6c24cda0fdf1ca2fad8ed424f",
         intel: "d1dff60c004311d6bc4e8635bbc4713be4c6facd394a4fc1b17e0acd47779858"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
