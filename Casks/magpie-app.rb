cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5581"
  sha256 arm:   "56cf38e030345e3374d8f15b3a0d7b7eae24f42dbff0718d0dd99216117ae471",
         intel: "d875fd1514362b7cdb30e167665c1f3cf3e8d46bc03f3d31aeec5a9e1416b51c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
