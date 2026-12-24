cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7467"
  sha256 arm:   "5bacb11d9b09a62619a022325bb26f330d502c39f9934e3bb783e335c99d91a7",
         intel: "4525f7f2f15b99d8785083a8cc546afd53665921602b61264e83bd3c2f45ff49"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
