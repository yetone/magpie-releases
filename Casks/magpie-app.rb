cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5339"
  sha256 arm:   "2d8051dd0ad78ae7da793df3b4435131db2aa23a66ab1497e6134f660585d519",
         intel: "b16f703d87c0c985528b35bed7715f2a3be33048dec74ea7b21ba27c3b7213de"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
