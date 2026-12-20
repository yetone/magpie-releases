cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6976"
  sha256 arm:   "506d4c9d58496fbe3cd61da61feb56fc0e96296d815a018fdf9950a630ea6aae",
         intel: "824d6c42c73d48aed7d7f400a8abad8d785991e32bd176f220369ff0cef52c74"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
