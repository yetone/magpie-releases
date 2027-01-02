cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8283"
  sha256 arm:   "8aa6c152e10f23fb5eb3fba15ccfd927fb88dd277286f1c126cc0f89b50b4da3",
         intel: "83a7aa921fb4eb7442eb780a05d45093c2a7cf0447cd1a39be5f2f71eabb850a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
