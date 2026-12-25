cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7570"
  sha256 arm:   "6252919a29ce058943d9f3ead92c651f4288e3b82c3f87331d055688a10197c3",
         intel: "dc96a74c8fea84e18236adce96eacce92d7db31cc1625e0b3dbbd321702755ae"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
