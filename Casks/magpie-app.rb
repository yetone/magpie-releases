cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5505"
  sha256 arm:   "a0029fdae8c0cec190040b9544f081d7dbf55bfb96e8f418006a1625d77c262c",
         intel: "65e1b9da719c99bcd7b2dee3787fc1a05591aa16da62e9bc1b3d3146b2d682c4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
