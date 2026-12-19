cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6841"
  sha256 arm:   "10abfcbffb63e5b668ee74e46edbd2b554f76f8b4417ee83a0ec20a53879b034",
         intel: "6f9d7d533d248921d9a88ba11ffe59c16492488c2ec666a48668d04094a05301"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
