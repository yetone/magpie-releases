cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5326"
  sha256 arm:   "f9506e360567c96b06acba1cea587cbda3414064b6a034e3f6dd330d5a30bcf3",
         intel: "700446e171dbda20024a4f9b64b68382203fa59598342f343bda0462fbc50442"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
