cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6386"
  sha256 arm:   "758e9b3bb6d0364a7833ace5f5b43782b5a7b1aac5ee2926530cc258f8f3cb86",
         intel: "f56395d20c6307edfeb53704fe106b1aa0e63026284fc5446456fc0f7c266972"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
