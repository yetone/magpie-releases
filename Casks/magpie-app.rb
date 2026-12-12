cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6302"
  sha256 arm:   "5fe5f50787ee54248d4cdb6195a7f11bcfb666d5dc2b038849b2ca94c10f7a4b",
         intel: "086de39a7de51dba9e5ad1a3bbf81ae426816b3b95f7910cf6c4d1605eb1733e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
