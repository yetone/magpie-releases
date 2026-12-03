cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5551"
  sha256 arm:   "9ab17e5f9a4f8dc7feec997bc0af49544007d4fe802c204292a46894005c9905",
         intel: "6c15b5076194709d4b52d028f1c66ca4ea2b22ba43f91d4918d8217074d50d11"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
