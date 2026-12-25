cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7650"
  sha256 arm:   "a25ff943c5d582b60f7b50d257b60bf5e00d274943e94b593a3ff77005890e6b",
         intel: "ba0173acf8c542363d864f92fadefaf7e5783dfa45ed1b7f9b43b4b016fded0f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
