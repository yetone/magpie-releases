cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6815"
  sha256 arm:   "48762f327391fd1a297aa0ff742f4f2f5d0dd835afe933a8b8d545e3128e0e6f",
         intel: "3a713ce281710c9c400f8327d7942ea06db8104cc2132e7055915a8e478796ca"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
