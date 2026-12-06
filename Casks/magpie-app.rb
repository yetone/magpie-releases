cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5792"
  sha256 arm:   "6b1310fe8bc4b5256f1df8cfccd242a82b3aa6624e15f142b53adb1b41f89d07",
         intel: "a36caab6b7b324d346f9fb1b18cb1e491e723ad927cbceace1f785f0add3b53b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
