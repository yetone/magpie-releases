cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6630"
  sha256 arm:   "964d0bb02d683bc76685a826d8e4226898e53901f7f2a07dd15d39711e414b23",
         intel: "5e4d536793f8b553444a5ae5131cfeb392f0d37e89fbf76e6e097f1284550991"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
