cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5988"
  sha256 arm:   "f199f39fd2fe543fff81f7f8a22d2d64fd7109fdcbed3e974e888818a49291a2",
         intel: "caf37481807fe889ad1606d8332257d607f82c7cf00ea7fcc66e2e9d60ba60aa"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
