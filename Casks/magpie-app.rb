cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5290"
  sha256 arm:   "f3b4576f2d46da1c4ed983b3b3cc417e4c6b0ada1d241053c1f000afb0303478",
         intel: "4fc917a6a37f63f5d2fc29d46886c6dc7e77a80990dd2e7f8ccc6be570229d88"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
