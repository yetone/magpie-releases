cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8225"
  sha256 arm:   "5323bb72b8a9e888ec3188873d3756ebfb58cc4306781c6e6b0e0f4baec25ff6",
         intel: "3e5e017b98e90d08ee0b5f1df77808fc490c8d9dcea6dce59bba57bca1ec308c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
