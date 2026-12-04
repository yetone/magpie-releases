cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5666"
  sha256 arm:   "b727275af3eaa63e784597fec4d93edfe0da0b79dd4299f799a4ccacf0f7c942",
         intel: "68ce2f6fbb1b8e963ea67cc5f9f76fad045ce496906829d9b13114473e2a9263"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
