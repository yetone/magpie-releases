cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8136"
  sha256 arm:   "679e78620f5c7de65accc6ef908c14d11cb2b9ef15e008f8bc7417c05998ed3d",
         intel: "d87214842d4159e6dbea1888eb8c0e66e792cbc3534fa428e4ff4be79804df99"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
