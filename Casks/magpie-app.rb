cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6681"
  sha256 arm:   "04d4066a38e2f16301f24bec1b76fc6a52c9a26bab0763c80c1c603cf59373a8",
         intel: "f7a227799b7d4841e03217fd5f5beab5f9255a9a0d2b93263b76d8daa805c58c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
