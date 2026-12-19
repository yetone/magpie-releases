cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6766"
  sha256 arm:   "832f3397a48109e0705ab17a3d306fe21ec0f6694fce809e9951acd530bdde64",
         intel: "244207709c183bad4943cc6a3e753068c068a5e9d270a2511c85e5a708cc5302"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
