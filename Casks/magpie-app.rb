cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7453"
  sha256 arm:   "20f522e5e72dcbc01d2533f49b283da6374efc795c5c663b495fd6c49bb816ef",
         intel: "429afa43f3590162b38d5559e596f08f79978db4e80d1c91b7dd8f3934c7f2ad"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
