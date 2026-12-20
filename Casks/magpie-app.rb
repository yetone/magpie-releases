cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6958"
  sha256 arm:   "310efe3e7bb29a7a92382638c873301237e2b1f070ce2ca5591828cff77c324c",
         intel: "5c6a63805e652d7f16b28f6d5ef6f116d27661f9e7f67690b3bab0d61777c1fc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
