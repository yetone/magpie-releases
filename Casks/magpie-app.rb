cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7170"
  sha256 arm:   "f1e0ca4ee66a23757d0c5da638148b1086019b6d751c01763bf169395dc33f8d",
         intel: "93f06008ed97835e748ea886f963bb9121734b0fc847f5f9e0fa34f35b95d22e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
