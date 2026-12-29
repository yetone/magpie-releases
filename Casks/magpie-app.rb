cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8035"
  sha256 arm:   "d22a9adf2add1475ac7f94fa3e80e5fac86452034e92112efa78d49ed7d44ac5",
         intel: "16b88a8a426680f8957a1837ddb58883996f45a4f0580074e2ce02c433288af8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
