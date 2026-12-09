cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6041"
  sha256 arm:   "3c8945d56c7615c5ac022df8a81cdae57ab329a72e1de029f14f2a96d1f3ad82",
         intel: "d3c17e2fb1d05488410b9148485f0e75b5766fc6f48b1328cfbcb2b98ca2202d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
