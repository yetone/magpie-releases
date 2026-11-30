cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5175"
  sha256 arm:   "d514163dce14b68b7ac7684dc41d81bc416194197c793a0db1ef15cbe85fb689",
         intel: "d525ef6802a71d8120a20268fdd73b6b4f3023c8dffae14a72c41e25f040966c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
