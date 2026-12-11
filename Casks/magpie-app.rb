cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6192"
  sha256 arm:   "9749c0ccde48b0bfbda26dff7ea52732c8531d5fd8a83926283edf66109712a6",
         intel: "65f93b4057c71e952f6206b06ab094273be058a5c8d6186a55d78fbe5f37d5bb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
