cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7544"
  sha256 arm:   "ff3c2555a6531d03fa6fc728171927277f33ea742b2e81cb66c510547ed9f04d",
         intel: "9761430e3a79a445dacdf6af861ac3c3d0833a7cac11b65168163b800e714b4b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
