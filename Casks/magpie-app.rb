cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5266"
  sha256 arm:   "f103f9dcec20fbd785c499132663789941a8b3fe00872a1839aaaca4b2525706",
         intel: "5b36faf36f4cf0cbd22ae3e7ad3041c4c795b5bf68dff419444f5f88f6072cc6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
