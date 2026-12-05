cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5739"
  sha256 arm:   "c522507d988907d68f1e700b14692bafa1d7706cd93ff78880de81f5247989df",
         intel: "b38de83f6554e902fb21ee93b35ca4287703554de8a00fe1a61e98c7a9f6991b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
