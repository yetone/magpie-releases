cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6292"
  sha256 arm:   "a4b9cc7dc1463274afca520e6bb2db64e733a84851597deb086e8d0dcfdbbb3b",
         intel: "4f025207a734f8f64c1bb33ea93914f07c83f0018e3727a2f69681ed910f807e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
