cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7686"
  sha256 arm:   "11a72a6d70077372a3aa02ced3bcba0e6d82f70ce0bf410e16089c94b43bb5f2",
         intel: "4cc137fb91f00caea0859f791e3bd46697e854fcd8a746c8fe94982e56e75048"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
