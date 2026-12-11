cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6180"
  sha256 arm:   "e84edaabdeac0155e67fe8ee42a2ffae10e5c57e11e16b3c3c37635d931aaa23",
         intel: "05b9ac3c642b5f6ec34bddff42aa8ec6666bce78f53c22aeaec1fee84d3b9efd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
