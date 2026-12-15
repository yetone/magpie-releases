cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6553"
  sha256 arm:   "9697bb0695c97f12543745d62a10d55aa37881c0804c0032cdd902d566822236",
         intel: "4b6df0467aa5bc058b45de726c3fb895a4300f1d30b1b2c571f0e3cb6cf55c8c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
