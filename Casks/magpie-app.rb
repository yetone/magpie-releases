cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5801"
  sha256 arm:   "d5c8abd6a963329b0c79764edb7fb7ca2efb233f4aca4efb978a18323d73f9f8",
         intel: "9d6e3935294c45b7aacc512374f197d33a9ce1b1a20b99610fa7ce476856b587"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
