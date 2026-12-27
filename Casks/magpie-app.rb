cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7820"
  sha256 arm:   "d1cd33456c2a98f6c5fa6a224cbc264f95abe223b41ae2981c55ace1f5f86469",
         intel: "efd7161637ead13ddd3a94aa153a9f732948856b2b9f068bc8fe2b96eabb8117"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
