cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6719"
  sha256 arm:   "b0eaa7660609a739dce8363554a19fa19c0102fc84f515c4870fcde0370d05d1",
         intel: "a1ff0a30acad397d9fc05ca953438e3051ce42d688792b8461132313a2579c81"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
