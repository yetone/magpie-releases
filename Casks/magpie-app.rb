cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5315"
  sha256 arm:   "6f0565d56afec812ec3c657cccc8d3f0238de78d9bdf4a4de008aedfbf4502fa",
         intel: "aa033051269ba5bff8931c929e6584cfc3672e1ca875c3c06a78076fe5adc9a2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
