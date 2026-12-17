cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6648"
  sha256 arm:   "beec0eaf7ce0d1f1f2ddf347fecfaf3e98672d933d95cfbf92f2c9297ab3848f",
         intel: "d3b5f8937a1635a38ef50d746e7c7727c43919a79edf8414d043353cef6048ed"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
