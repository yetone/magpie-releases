cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5935"
  sha256 arm:   "7c8b5b142b91d56f41dd4391e582dafa4a418bb2fb75bcc7b7c910e0fa17344a",
         intel: "246a3019875b6c686cd78332ca525ef7b74a610a1739216f495beaa1fa935d92"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
