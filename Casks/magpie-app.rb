cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7332"
  sha256 arm:   "8d4056ee9f50fcb513afd6f284839904b3327447d487bbb509ad68b950bbdf6e",
         intel: "597913543e4b7c6e1a9dcd712b917a76a1b25f8456bb85bfa4f07e0a0eb3f543"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
