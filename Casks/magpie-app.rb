cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6168"
  sha256 arm:   "a73cfcd2f06716a065f4ddfe2ede6a1c50a928b8f2076fb13e8662abd4e8b202",
         intel: "a53414aa3d73f6e965127efbefd1080e8c6681d0c1b4c57b37fe5400f43cae2a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
