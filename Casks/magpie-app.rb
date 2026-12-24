cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7386"
  sha256 arm:   "ff402e32e323d30f912523d9b96c6e74508ef7be0142c7b1951fc89d629a7be9",
         intel: "5d739a7d09b67bc33103b6cfd9b8ad50d179f6811876f07f40bbb5fee1982d10"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
