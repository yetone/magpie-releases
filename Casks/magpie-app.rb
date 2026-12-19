cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6720"
  sha256 arm:   "9673ac6d61caa25ef3896cc36900236094fcbe000cdeb0a599891479df0ad9bd",
         intel: "86b310b724bd3efcdd12df27313e9e89dcb7707ab857f9fb1359cfbbcf8d6542"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
