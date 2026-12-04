cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5594"
  sha256 arm:   "0284c4de53e97077542ec2e57412972cc4ac78dc32fbe7bb5534b2b38e52b88c",
         intel: "1290f2896ef582a8a3676c9eebb9f541f3b70dc355c648dcf76ea23a306899ca"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
