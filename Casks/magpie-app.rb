cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5799"
  sha256 arm:   "7a1b5403c619d3807d81679515a1eda2110f36e1891620ad5078be8e8f3ce201",
         intel: "379583b155ca128a72d8efbd66311a402825c9beada9f4d8afe436c83bf995d5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
