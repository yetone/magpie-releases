cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8227"
  sha256 arm:   "11f1b17cc2d06da0922812a62ef0784b252742cacca38b9bd33159765f6f059c",
         intel: "894d583e00fb01c8d29287833a186a5a84c998fc59f891efd500a066617c3783"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
