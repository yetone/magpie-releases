cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7907"
  sha256 arm:   "1b993646d069c54fe9afa10c473d0106ab02d98e3a1fee4c3b1cc7cfad4e2884",
         intel: "35cd78a02257b50ca6909e53f16b9344a21db5145847436a1e530483140dd031"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
