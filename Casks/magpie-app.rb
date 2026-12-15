cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6545"
  sha256 arm:   "80712ed7ab2c5a8f2eec8e3c7b94444a61ad60f17a1ab975cc2720bcaf440d12",
         intel: "5503591dd1ebd81d71b1ae8079b720a6f3ab133325c01cab4d6f0c13cbd74eb3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
