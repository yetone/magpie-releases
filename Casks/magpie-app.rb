cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5180"
  sha256 arm:   "ee2bf39878925780cec4be36bc9162ab44d986e8e3cb60c766607f68e7cf28fd",
         intel: "47354c618049c031bf375c0799c3b00d976a9c83d2b7095a21602cfd0e0967ec"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
