cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5195"
  sha256 arm:   "7ef72c279f734f5035e235b5eda7d155038eddf3319e6c43286a38cf38ba31e3",
         intel: "3092700f6a67d0a4aac678341521633776210866739ce4daafce2cffd08c4f7a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
