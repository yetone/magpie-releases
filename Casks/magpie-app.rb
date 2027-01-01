cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8214"
  sha256 arm:   "001624e8341d2363a6858baa9f027282c28cc7547d455ebbb029c2167f149d67",
         intel: "0d14b93ef8e8a575ef7b8c86c1825d87fb7af4935dc9fcd745320edcc08dedec"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
