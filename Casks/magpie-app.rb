cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5580"
  sha256 arm:   "b20963ec089b86d05d37783b60423bf9abd08c0793045c6ef43177f27879501e",
         intel: "88c705ebe315946444e3f943798fb3bcb7e112cee7d857fe80d1c144811e6fd7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
