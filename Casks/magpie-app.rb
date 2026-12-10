cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6072"
  sha256 arm:   "a555cfd0b2dd890bbe01a019a3188625045c386243c78bb345448acd6a865e0d",
         intel: "60747d6a6fc87a5daa738eb61d9e24e7be05d670e02f4d1aa74ca6d83ee6e8bf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
