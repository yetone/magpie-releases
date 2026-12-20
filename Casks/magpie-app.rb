cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6899"
  sha256 arm:   "7546d022c637b702df1542b690b8d5784e25a98aae4e6da30eb89459d6f172aa",
         intel: "867de9e3228ac70fd4bb1255fd275ba1f95fca91ac238d9826c6e4c95e903e41"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
