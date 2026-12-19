cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6824"
  sha256 arm:   "1484a77521fe391784033c7ca027a4cf7062e0c7492e6adb15b8b0e3eaad9f6d",
         intel: "663951d5aaa24d62655204071e53c8aa405321e7e4e71ceeba17a4bd7fe40a43"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
