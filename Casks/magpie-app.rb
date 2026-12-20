cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6910"
  sha256 arm:   "a5224a7eaaeaa8260610858339bed00abef97b43f4836f0598731e7f54876fdd",
         intel: "1dda0d751f07393843e168dcf85cede05ca20e44c0f1e832724a63b54f8df246"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
