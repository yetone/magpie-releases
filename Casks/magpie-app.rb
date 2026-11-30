cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5221"
  sha256 arm:   "a1f063ca63e5b82cb46bce20fa091af86d576cb9dbf4a5223f68b458aedeb63e",
         intel: "f19df5a3364ddd7c39f248a7f1684539fa6e94db0f7564fdda9eb2864b06f7d3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
