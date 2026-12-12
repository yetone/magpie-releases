cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6336"
  sha256 arm:   "dae986ff2663826e64e25f50d949a4b7ffadcd55f90b0ed92529849db42782ab",
         intel: "5eb67d6407087da245665518bee13af5410da42e184f4ed229ffe9e17ad3a9b6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
