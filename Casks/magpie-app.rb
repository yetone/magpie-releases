cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7517"
  sha256 arm:   "ed69dfd3827e65238b0663dc3f596ba9669a30782d18e3f5f76d27cbe62a9a70",
         intel: "9429b762628f0671b8217dfa3a26ea0bf037cb80f269e2161bf43f34aec00d2b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
