cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8122"
  sha256 arm:   "a1b6fa2f54262b9174a63fa491341112918afb6ceb16715d46b02b143950817d",
         intel: "030e8c1a5dce6d2ffd254ef5a140b497dcee9d7870cdbf2994cf64462464fc67"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
