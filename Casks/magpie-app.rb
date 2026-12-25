cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7620"
  sha256 arm:   "2edb720c4b01e34634fd747dc7e17a9585e858a08cae26654bf6c5765fa01324",
         intel: "601f8a5853e2b3f8cdd2180f016d38c622a41dccb32f212d2512f6d14bf1b4a9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
