cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5753"
  sha256 arm:   "f66a8efb2c0820c1cab9295069bf09beb700a3f510e5a400de0183bb6e1df2a1",
         intel: "1ec4d91501dcf28368b43b2601a5bb10b25db5814ad80b69431827d5470c7f22"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
