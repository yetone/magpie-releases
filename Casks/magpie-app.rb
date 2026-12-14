cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6465"
  sha256 arm:   "c1f040dfb9330c68ae87cf4645dea576f96ff4d16e35cecb5f50979fcbb5aa23",
         intel: "ae1909cda8de3bba23bcc58df623cabd379beb733100367627d50aca355ac1b8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
