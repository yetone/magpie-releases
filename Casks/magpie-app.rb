cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5471"
  sha256 arm:   "57c70064f6805c3bb28667b5ef5ad685fe292d6fb68938c78c06f3788660265c",
         intel: "7cedd1c576c494de4be29f82e44db48cbf829ea72a9d9f2fd81a228e3c9f9a77"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
