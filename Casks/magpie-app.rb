cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6157"
  sha256 arm:   "9aa05cb8b9f4aa5dedc81fcc8aaf95c6c8d15e14ea8183c0a6940681ad84880d",
         intel: "c1070a93520747c616b2eb8c486334ee4a8e0e49185277806bb91c6169c2b0be"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
