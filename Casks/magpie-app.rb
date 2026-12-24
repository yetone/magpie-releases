cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7497"
  sha256 arm:   "57dde73a09a1979e6228e7430d5bdd98b40c919fcd42c5a477913577c6ad368f",
         intel: "ce7e33eb7298995e4a74f59d6bbb8f53b886a20969f815cdc31c1fbed554d8bc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
