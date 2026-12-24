cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7462"
  sha256 arm:   "1556c70818d120be54acc49ffba1c55c9ea2c07ca178499315cb2e7bdb5e03f5",
         intel: "f0cad8f22566684d231d94f68eae72ede8b6d4304ae13fab6aaa344a54a7f9cc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
