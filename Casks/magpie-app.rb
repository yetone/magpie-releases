cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7731"
  sha256 arm:   "4838f742c5d34f5a7814d6e539f51bdb5d631ecff4bca8de6b8885b2c9dfece5",
         intel: "f96db914c4f7ababbc7489102e913d6de611e354cb9b39ca7f8f9186c81be701"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
