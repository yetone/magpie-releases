cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6371"
  sha256 arm:   "490abb6a254bbc7ca4589ec504648ad6b6a5cbc71baaa2500723df2b9e4fa6ec",
         intel: "3a2805fd613e4c4827aebdd3210876979a1fbaf61502f198176df4778c6a03e0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
