cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8003"
  sha256 arm:   "63d4465b8aee3b15d1e057c8f9c27a571e9212f97e1bc46098f3672aa109ba28",
         intel: "319dd7f3d89a6458cb8ae042553c73ce6ed069de331d87731ace54901e7ead6a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
