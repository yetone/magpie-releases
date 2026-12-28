cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7935"
  sha256 arm:   "a029997932f5c1455c82cfcea9e87c5eb46186b5a6ef5cba3e8fabb52a2dbbfd",
         intel: "59d024193b6f885628d9d8add56482120ab0de436e005e9d9252661e19a2e777"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
