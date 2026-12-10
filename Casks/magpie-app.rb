cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6098"
  sha256 arm:   "766ce58ed65a73e2451c5f8db7aaff3661be978cc727ac5364d5089e3eb45804",
         intel: "e732300b91674738c29233e6f7ce1d420da753e747890fc21f6ba3f0c8997834"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
