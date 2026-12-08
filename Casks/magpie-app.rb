cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5941"
  sha256 arm:   "f9ffc938c732705c6fecfbbe503ca920221ae859cc86c9141a2bc325056b863c",
         intel: "995675b5747fe101451ae1e332e655bb8e9cc2eea67a0a9366e4324e66fa98e1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
