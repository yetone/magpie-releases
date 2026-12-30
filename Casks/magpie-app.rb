cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8057"
  sha256 arm:   "84070d1409ed5f4409f83e1aeabc1dd166468e4ea67628ea1a688cfa6d08c92d",
         intel: "facca880af661b495be216b6232c9704f2947bac5076c3588614b1de4954c799"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
