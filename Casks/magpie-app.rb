cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5449"
  sha256 arm:   "d65a303b12620f5765a4ee83ab39b2d332f1197c7259432859bade310c914678",
         intel: "d38f24b249031547fc51d0960c6af2e94813192c403ddce2c2baa92c4196c3b9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
