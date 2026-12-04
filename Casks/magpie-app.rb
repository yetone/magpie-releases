cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5605"
  sha256 arm:   "3198f1818cdb137f2f12a1f195b5b77be60d013c115ee022a49dca7e7fd14625",
         intel: "914ae2346080f1d11ffc17a681b623e865675a50fd7d46afc70908f6012eaa6f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
