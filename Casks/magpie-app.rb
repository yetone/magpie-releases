cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5502"
  sha256 arm:   "14c8dd355fcc4263123216b07bd29c92ed2d3af81b0dd35bddee3f30d6bbea8c",
         intel: "6bf6d14ffdabe03f0ff5f0103c3446780abfe85be8446e25513a94b06445348d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
