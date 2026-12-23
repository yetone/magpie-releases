cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7162"
  sha256 arm:   "3bf9388c1474164ea5fe7eac69482efded298b447e7d3cab91ebd5a8d7849ea1",
         intel: "5a6a7e2b93d3b2e0e931dc9213e81555a08ee2b173565bfb805b8fd852d70cc1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
