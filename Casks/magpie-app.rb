cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8256"
  sha256 arm:   "d29decae30f4096489149b79b457dd327d01070cd81ace76f227112293b9b67e",
         intel: "96d55568b9c023db91b85896283b4da1d7546c30e7deea26430142e42112fb1e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
