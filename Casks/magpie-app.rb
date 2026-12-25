cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7641"
  sha256 arm:   "bdbd0baf72e52a85b5785e683b0eb496fd3c4976b6a5eb8537317a694c3c37db",
         intel: "94bfb5edf3cfab1411a6119721f492ca945712d88f3c7b04398a0df6b0075fc0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
