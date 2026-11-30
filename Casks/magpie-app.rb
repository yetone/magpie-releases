cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5190"
  sha256 arm:   "d6408fd0047014bb5f08dead1ff42dc4e9b6891fd1ba212242a773fb2fe5bdcc",
         intel: "d07c0f462089506f4eb9cd2728358b9671d72782f3795214948e54fefcf31f25"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
