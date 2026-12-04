cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5617"
  sha256 arm:   "a66c52cf955163ec682ce4daca804546353e472760fcb42e30479e1cdaf0c830",
         intel: "88d64539adc3a948905d8558469cedca52d19b0c17ca476a2cb1db4e20a51b00"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
