cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6822"
  sha256 arm:   "c51d75737bdc41b3c1ac42878986ddb0c57baae95986e190212b73885b17fa21",
         intel: "795645b7c5c3a0625be5bbc914040bec217f642b298d9de23c8e9a9564d69c0b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
