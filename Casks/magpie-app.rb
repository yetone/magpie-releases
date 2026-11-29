cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5104"
  sha256 arm:   "c514d8f8d7da30f7b33251acb5eb3fe9215d448088fefe75fb3be9205a021dd9",
         intel: "7387ba14cc15da50c75ddee99e6dd2167544d1b9a7c1d566792ac10c4a971c26"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
