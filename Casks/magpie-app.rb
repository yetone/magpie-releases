cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5699"
  sha256 arm:   "06bb6de7c56daa8040409e932bfb20d5d33533fc39cf0ec0faf6fa5e170fd818",
         intel: "b8faf76bb9345625be4e9cb7266dd986dfadecece89d688d0a770420a37987dc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
