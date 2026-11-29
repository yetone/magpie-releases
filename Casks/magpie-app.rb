cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5128"
  sha256 arm:   "7b00645be6f75e78f3277e242123573c6a12afa14dbfc46178075192a6c194db",
         intel: "f31f819b395c76e545ce646fe2092dcab7b21b2bc1781de93f1a6f0bb0e7a112"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
