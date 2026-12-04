cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5639"
  sha256 arm:   "b8c54d7f3bdc30c4e45197e60d85f6bfec4f8a399f2e7eb01f4ceafffb449d82",
         intel: "1e8371060d03c8b16276edbaedf7d9752c1c4ac1b8f4103c4c9389d352c8356a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
