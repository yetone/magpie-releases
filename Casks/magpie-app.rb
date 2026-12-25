cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7689"
  sha256 arm:   "4455e3effd033334874440acceb1bfce4b2ff1f4bd562088fc693281407d32af",
         intel: "1cdfa63eaed24a25b71b42bcf8e38cceaf324da6551dab238c7922dda444377a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
