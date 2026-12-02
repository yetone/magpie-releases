cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5327"
  sha256 arm:   "3b463ed4eb42778495eabe0fc903a2a7a48571f1f062012976e9b323a71dc999",
         intel: "45ec50fbd1faec819cd818fd21d113e8de8e02a7253c191609bcf72d8c1a9156"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
