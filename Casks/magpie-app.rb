cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5188"
  sha256 arm:   "a429b3e7ad835136b012de781f835911a332b83b48cde53a03ced834281e4533",
         intel: "4c6244acf57800ccf57b4c247a9673d62581351417ac1f91ffea00c5eb049cc4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
