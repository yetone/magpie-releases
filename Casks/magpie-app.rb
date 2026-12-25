cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7665"
  sha256 arm:   "6b6b294bb9aa604c6bbbfdd0b830c3eaa5f61209fd16a5ce6ec864644c98abcc",
         intel: "4e01d3444a3e55c700dc6634da3afcf9cc2bd1ecb22c31b52981cfaa5b308cb3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
