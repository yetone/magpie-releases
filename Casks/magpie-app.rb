cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7662"
  sha256 arm:   "720eae727d1f2b68ae524ff62590a5e5ad70cd095dd46740011ed9a6c2d2a0e5",
         intel: "4576c8cc9d1028ca1d9693ea5e2682b0d66d1b6825ba8b131c775523dd14e93c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
