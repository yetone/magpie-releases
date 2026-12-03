cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5517"
  sha256 arm:   "7eb843c0bcf48568030a3caa63cfd4dc0c630313745f13c4c4bb4ba75f792ef1",
         intel: "2430c9423ec6479e80a7e6d566b6bdd57a01a5fef2a1d0f2351f6c3029003792"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
