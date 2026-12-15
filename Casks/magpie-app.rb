cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6587"
  sha256 arm:   "abf02e586a5bff7a3e1411ee9336724ce07c9af934efb1e40199b62522c655a2",
         intel: "5f403862b68d69d068e491b667f98ccd799ed1de3676bc8ec0a842e8e692d5a6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
