cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8158"
  sha256 arm:   "be7765d5112b3177353e993b321f4a8a2d2966efc75447a187b38d61afd219a8",
         intel: "7fb251feb972e828be97b6c49e78edc34f91d28017ed1622a553f19c59447462"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
