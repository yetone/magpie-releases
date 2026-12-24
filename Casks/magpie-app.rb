cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7338"
  sha256 arm:   "2606fb3f5a2c62f14540f850591fcf50bf70ae0eb07184b86deff4e8467e6367",
         intel: "7c35f488d65c5997fcf68cbd5e8a2042d31313f97cc985dee8349fea2ba0cf19"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
