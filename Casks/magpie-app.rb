cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8269"
  sha256 arm:   "10bb2860192c667cb7c22664a0f66126f39a03452661e9e032f925ed2785155e",
         intel: "846dfb5d76d7955530a751af03b33a12d526d1de9a31d7f6294954bfcda935c9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
