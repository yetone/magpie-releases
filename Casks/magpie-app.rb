cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7561"
  sha256 arm:   "bd055daf3450fcd6958e9ad0b36343857a00067875ff9b0cb549681454fe40d1",
         intel: "6dc36ec3554ce8668f240085db70b16f5e72d4c605b6b0a4ac834275f80d677d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
