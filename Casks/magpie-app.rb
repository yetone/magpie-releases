cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6879"
  sha256 arm:   "239827e2cbfaf6e4a426446e4c1a1e314085e1bbe8c04bc7b2cd70984d7913a6",
         intel: "43bab8ad9c44db183294aba1355d34a633c56e629affaff3f63a850730478364"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
