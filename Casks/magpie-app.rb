cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6489"
  sha256 arm:   "2d566b210fead724231db3000f846fe1a98e22d0b44a88c8898dbe6b596d95b7",
         intel: "6fc26e1b8722fe8f283c6cb0ec05fd694f966099ae67ca8a54304859174e93fb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
