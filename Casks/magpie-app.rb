cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6238"
  sha256 arm:   "0a29224c0bfcb4faef7361e6d164cbb5f68c244b8d288becbc0939ae05e52d14",
         intel: "6d1beac62f1b973fe985be41dfd3b309fd86af1a610e2cc3c1be88392d055457"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
