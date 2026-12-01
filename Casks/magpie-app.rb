cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5286"
  sha256 arm:   "32cb28588b23b451c837d9c03a53246eb2f2f239d077a297bfde948aff064a76",
         intel: "220e360e4d3224172e2b509f7271e9b3ba1de3efb17a44d47fd271aea83b5985"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
