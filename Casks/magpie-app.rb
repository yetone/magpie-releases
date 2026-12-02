cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5337"
  sha256 arm:   "1c89c5b318d17d33b326229e70d840eb80f7ce1d18ab2cb6bec4b941907c2818",
         intel: "3388da1bcc745e49ce3ef2e5d29df7cbe5b2cdbe9f000a1079c89f4ea268893e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
