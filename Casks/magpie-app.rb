cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7120"
  sha256 arm:   "0d58d1427d52b37328d67d210f34b2e89c0d0efbe0005fbddd5ebb5b8b19d5fa",
         intel: "ddf506295d05ea1968784f0ea35b8b3a3eca8245340b6806dcf87bb82e83988e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
