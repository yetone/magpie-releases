cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6134"
  sha256 arm:   "cc105fd56afa07fe548f3e5548ec01bd63f782a6ccfcd6c40c6d84e5ae6f15af",
         intel: "0dee1e2fa8fd279f5e8f388b6aa6106dd742a7d3a548b15daf64d9bfaee36e63"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
