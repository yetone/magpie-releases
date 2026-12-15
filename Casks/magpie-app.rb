cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6548"
  sha256 arm:   "de1d982cab0aedcf0bd70a7a51899aabe5116a67aa1e6d879bdc5cc08cb61766",
         intel: "e84b092ef1e4e294be0ef103065e472a13178f8cd6ccd9fab4e3c011fa12dc30"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
