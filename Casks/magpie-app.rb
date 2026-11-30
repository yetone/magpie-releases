cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5211"
  sha256 arm:   "731a047537b1bae527df37da4a5270dc5eaf6cff1d479ad69ea32670f6342cb5",
         intel: "004702bf1d4f4e76c4bbaae2feb5785a94ea298a23bb1d9d78d0ba3c878c88dd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
