cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8095"
  sha256 arm:   "057ef8a9064f487110ff247ec758104c920a90b98bdd5e83efe0af3f46121944",
         intel: "3116959717d32e326ee9cf7b03c39b80d4b87c2fb8e1b039e66bc3a098f025d3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
