cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6627"
  sha256 arm:   "7ecbac0e7626d998bbca6b7732f2fde3ed695265da01c2703c4842e37e5a8904",
         intel: "eef6b7d89e471c05ca8b3ff9a4932e024638a4dfcf2124e447b1e81dfd6f95d9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
