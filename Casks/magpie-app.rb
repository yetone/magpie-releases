cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5783"
  sha256 arm:   "3b1338d444e610aeb0c4bcc6d987eb6c510bd9440fb504b77ab601ba1b10c582",
         intel: "94dcb98cc72fbcfc9bf3719cc4f854274e2d33599bf2f26340123bcd93537d0d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
