cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8094"
  sha256 arm:   "270ac76b95d981f280059180b7c67177ea6aca4382683bdedf8a467d7d8464c6",
         intel: "ca14832dd6f987bc04948e89331958714e96ca010b4c1796429cc98dd46efe10"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
