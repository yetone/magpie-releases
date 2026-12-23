cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7178"
  sha256 arm:   "215aeecfae68cfdadc6771bd9a8ce9895fd43ebc4fb320359cf7717d3f1314b3",
         intel: "65e853af08839d57a0824e4f0a008b0f89b63a115339b1fce7c8646db2fa1ae7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
