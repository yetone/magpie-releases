cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7582"
  sha256 arm:   "8475589093c1d2f02a7607dcb3456f38f0146481bc2165ddbf3e396ec5fea996",
         intel: "fc859da1c4f19d2453efc93bacd7ec4428d0465f32b960f9d60a1174ce41db4b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
