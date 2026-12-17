cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6644"
  sha256 arm:   "8266da61d3086a2f5846c22dee75635ceea7c34c4675f384733034aa3867cd7c",
         intel: "bf4e7897608db74ce829f1321403eee943d9677cc2285a4083cb0dcd63af13d9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
