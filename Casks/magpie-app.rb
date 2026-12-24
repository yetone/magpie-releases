cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7428"
  sha256 arm:   "07f9956e4459b5d572d0235b2c01f15329f241c302149a34a28eb2b591297f25",
         intel: "c08d32190c88b4d2a1e2c1a7a05e08c7b5127f6a26a7083e9b2bc9bf06917364"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
