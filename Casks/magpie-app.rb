cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7782"
  sha256 arm:   "50a629f07f8680ccefc9b35bbe5386780c182dfbc270e253ff0aaa0980d6fb1d",
         intel: "e3e0b6fd12152430c8af43a42f122ff2bfee880e73f91914a15a6208a7a3e9e8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
