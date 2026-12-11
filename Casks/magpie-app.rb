cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6188"
  sha256 arm:   "8de72ff57aea3ce3a46b3384240f1a567e26138a2609ac12a6b0a88ad6c88eca",
         intel: "b5b4f8d3b47ff409c0bd747aad4644ccb7b29c9bd5052b3eb71d43241256f889"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
