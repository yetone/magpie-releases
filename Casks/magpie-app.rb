cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8217"
  sha256 arm:   "9143457f05a25255d21d2cf585f3e2f50c980bf6a34a4d1d2ce6b2076f030383",
         intel: "e4a99f860f87e51a6da8a590bbef1e3dca49ede32cd819c7fe8897699854899c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
