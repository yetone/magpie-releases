cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5629"
  sha256 arm:   "961d32b6dab6ef5ef209809435d8a8ae47531b46ef1f2700283a660a9cb1cf83",
         intel: "eb221c5d3ddfbb18d337eee7681d49bfb784452ceadc97fcbbcaac213d092260"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
