cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6315"
  sha256 arm:   "2c2ca94b75c6ef0df4b8c80eacf687a09b84372ee5ab2c6464dbcfcd6e533136",
         intel: "bad98a3dec4fbb9013018b47a54aee858b869b9fa00adc01ee66bec8b89c711c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
