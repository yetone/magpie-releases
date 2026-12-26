cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7729"
  sha256 arm:   "8a768e1ab2f16fcb7527797534ac6226c50a5c3f401f14a0bcc959c6a5479c9e",
         intel: "c3b0e93ef586a0cbb3cc2a7b3f79efc74738be68ec2b3dd424d3ddf73fbbca57"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
