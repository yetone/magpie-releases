cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6514"
  sha256 arm:   "8c935975079feeaebaf4bb104d565f2581b86fcf83515d7c15e52ac3ec4c671f",
         intel: "81c57b07fca6b75d8971d1ad83098700a9d1d0d1de490c05a8d8ae13617aa211"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
