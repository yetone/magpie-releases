cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6256"
  sha256 arm:   "442a25a9586f5f327d187f02f239550943f608260497a7572d42d74d7234f623",
         intel: "fa8da80b20e9e0ac87a02f679029368a055cbb28bf7644999e927aa0270aad97"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
