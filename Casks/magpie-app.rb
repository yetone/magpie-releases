cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6069"
  sha256 arm:   "e96f2faacd667cc5ba477b4ea3090ff0d2b2b4e7332dff2c88502f1cad1abca9",
         intel: "a2b0ea5829615ded9691b77cf58230e9db08e0cb4bbb6e5fe66ac6fa8077fa88"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
