cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6385"
  sha256 arm:   "2f86febbb25ec2692b2c09811c31db1d919f8258828cc34fd3aeb9a2e70967d1",
         intel: "02bcc6888dac58dae6c1f75652f8e72f6976c2ef690ff882952c24c458a5fdb1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
