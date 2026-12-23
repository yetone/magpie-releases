cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7213"
  sha256 arm:   "ff9bc7daa285dda3ff99ebdd261cb6f6e4343c52206a3557aae2d4c48b5e1184",
         intel: "c95b8add7319972af6fb3026cb1e4e91a5de008ed4170c18a287decf4de1ae8e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
