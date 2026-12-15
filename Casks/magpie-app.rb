cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6562"
  sha256 arm:   "8f9ddeadabe3ae7e6951a315ce762096549b0d2054e1e6cdf3243cc0feb49c3b",
         intel: "5f91d0c3b559efc24c4660124a749f3d20e8d5d15d45c065f9cd96fdd2281286"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
