cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7900"
  sha256 arm:   "bf9b7c2238d31736eb06d543fad86b2947b60ffe2ed46e234d0a48bbf8631199",
         intel: "9ea30f5412fdf28e90567267485dac322737b14af4d879b371f005bc334e9c71"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
