cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5116"
  sha256 arm:   "204c7acbe92a8b35bf3a449f87af8ae2536bb82d2b5677ce0ed8c2064cf350cf",
         intel: "5e9a7ef3f57110bd1a61176d98c782cdbd4b7433cd2e182490c1a810b93f5f0d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
