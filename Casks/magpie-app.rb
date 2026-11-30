cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5227"
  sha256 arm:   "6af167a87c1c3726ea71f636ff7b8217cc3b99a6dde1e131b2faf70341b9cd20",
         intel: "3faf9137db093bbb411c633e00e21f73fc5cb2d9892985f6c9e77bdccc39dfdd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
