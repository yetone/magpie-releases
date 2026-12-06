cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5839"
  sha256 arm:   "c364729b510af9681dc0010fd1d06fb370e6348d1cfc907f49762a8826b4ddf8",
         intel: "350672c7703cd54fa762b6a218f36a11dea01a48ad50b96ec81974ede3d93c52"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
