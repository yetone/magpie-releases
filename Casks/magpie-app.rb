cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6891"
  sha256 arm:   "67fae1c40771067bb7e8c1043b2aebcf20358a4495bc134aebb63c1cb97e3adb",
         intel: "1f3c2cdfb57f0eb315967b57ef22d415cf1a36e128932b45577a4ccb4a753f0d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
