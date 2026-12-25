cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7684"
  sha256 arm:   "59590a6f44960b751965895ef45f8fd916752013b47be7064d12ac88b1e01a26",
         intel: "56f964721eda1b14a0384aa245e336c73e3a68612dc980e3afdc1e4295f0597c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
