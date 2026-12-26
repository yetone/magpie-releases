cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7749"
  sha256 arm:   "eaccf5413134c932feacad4e7299ab8387dd2a7b43a71aa6e8abadde9d50c3a5",
         intel: "649a29fe033be5aff1ab58eb8f44e02ce38d0127dee7e71422c8f8037e2996cb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
