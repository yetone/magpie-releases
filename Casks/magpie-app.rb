cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6828"
  sha256 arm:   "9c021ba086882e9e18242dee26cadbcb0c976fb6cb4b0af938f05414a1369180",
         intel: "d552fbaf50c526b7887067cdde787f1d9d188867b428e89e8d4b82a55868fa62"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
