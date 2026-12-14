cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6453"
  sha256 arm:   "ea1e703f05662312c9b153e9adb275021f900baad08b04201767e35d1794c395",
         intel: "67cacffc37bea2224bcb14199c7560ed6ad821619c3eb56dbbb70f3cae6774d8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
