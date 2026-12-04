cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5640"
  sha256 arm:   "da0ab930127d04b76a858f924cc9ed8d76d4829b2ea39d739d4cbf2f34a698cf",
         intel: "b39708716736de4e98a7beb19a3817b40e4db6ef52cac14821e7ac46d0560b92"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
