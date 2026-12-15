cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6601"
  sha256 arm:   "b83309e09636fa12673e17c0cffce5dc9b2ddf25095eaf0bdd34276f23e88e10",
         intel: "62d610c629257899d61259d75754029ea0ad670cca13a91785047f25938f9e88"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
