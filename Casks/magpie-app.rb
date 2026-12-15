cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6550"
  sha256 arm:   "9364e9b94190932ced947dd69f5a0789f590efa1d155d3a976b95901e24d0405",
         intel: "b8449a40a4b5391f4c335c3a902b621926b85d95e9f7e886c628fe2e601a3104"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
