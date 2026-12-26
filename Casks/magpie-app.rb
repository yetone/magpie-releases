cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7707"
  sha256 arm:   "0ea3656401190fb9c63764ede70901b4e32b1498279a4a08abafb070e2cbe9bf",
         intel: "460b9f37e251efe483879a144a47114cf4fd9d5adb07dd7ec532d3e30fb7bd6f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
