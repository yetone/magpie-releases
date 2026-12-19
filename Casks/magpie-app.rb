cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6796"
  sha256 arm:   "3143727ad1e0fc99a87396551a701619f083e88055f3792f95f02d90458f7745",
         intel: "cfde35c8ba4522e04cbaf491cbdb378e58959a0648bb8bdba433a2969698b7f6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
