cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7694"
  sha256 arm:   "25bb013314bda246c0ab744d1b65e32f1b93fa0d34decaf254984e21814e6155",
         intel: "9b64008c42751cc5c9ca5c8e91fc6a13be159503e8d6f164a128e0ff701c2030"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
