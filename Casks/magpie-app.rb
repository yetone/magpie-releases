cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6089"
  sha256 arm:   "7c4fff72d283fa3ee9da4ef6b766dfe04b1d60997e1ae76e529e27ace34138f1",
         intel: "b55d2dea47fa62534d7bae356e4eb2af9a6183ffb0442fac3512b0c4a5f90099"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
