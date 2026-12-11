cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6261"
  sha256 arm:   "258746b8fb0b29fcde4c153a310d9b81804652a641819ee68803ff900944a9d7",
         intel: "5baa296c82f17b36cda8e9d038ef85341c2b364c8e6b52edc6a3ee77c7da58f5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
