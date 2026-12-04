cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5659"
  sha256 arm:   "d08c5f3c601baa31f7955e0cdc72f1da2e902d51c6277f611a1923bd33226fb8",
         intel: "a466decea04e2fb6c49f0473bb3bfad7b454f8728f93cf0b298fbe1c6567accf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
