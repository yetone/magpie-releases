cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6838"
  sha256 arm:   "9adca62afa4bf8c48a8ff22d0d951c060287dd2d1389ead18ef8463fd70269bf",
         intel: "0962ecf922f264cb7869cb31b911bfb1a0cbe8d609ed02d66c18a3bbb1ae455b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
