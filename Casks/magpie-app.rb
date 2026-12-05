cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5721"
  sha256 arm:   "0d5659b7eb655553046b0be8c40e6180f76f759a42ede23014c96789324323d3",
         intel: "4f173354ee7cce30fe171b19e4d62de137eb4ba2c889cf5e806ed56c23d381c4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
