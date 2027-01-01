cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8204"
  sha256 arm:   "48407cb5a5af6e493e7d51cc8a648b3d291520f95933b39dce616db4e6c58e15",
         intel: "65fda2a049afadad008bbe71201797c7ba03ae869e69174d39cb915731ddb9cd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
