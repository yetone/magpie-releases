cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6274"
  sha256 arm:   "06ae467d4acf09341fe80e4abf5a9a5d2d5f3288eb49ed586dd7dd9a4d92dbd6",
         intel: "1b49440dda245ce79e60bea70c735d623d558b80a946a238a6b9456e88b7ffe6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
