cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7173"
  sha256 arm:   "023adec57e1378d9424ffa10633460f1410af24be75373fcf64d8ef4e3f3f926",
         intel: "26383b2a2d329c17b7cea3cc9b55787cca133f8d72017725b54b811aaa329eea"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
