cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6662"
  sha256 arm:   "78fde1becacbbda9a913035195af0c8a069effb26a125f8a7a7568fae3994cde",
         intel: "73247a37522afcda49bfbc4019662038f8e55d273b86db0983dd8d4a4e0b993c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
