cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5998"
  sha256 arm:   "3e25e212539d6cc92dc0737345475d9bbc93d938322154ecbf735ca9b7b71b0f",
         intel: "4ee1803241067016e94c2f782dfd24d91ad535c673e126d9c32d01b7d67098b4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
