cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5098"
  sha256 arm:   "24187ed2f7012111e778aae671777747779ee1669f1876ea3c881defe61fe677",
         intel: "2cce760b5fe94947245ca6c4a2d071ac5a4a3dcc2d7d1f358eee18b15657173a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
