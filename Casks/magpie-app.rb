cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7671"
  sha256 arm:   "4eb8f390e8756cbcbe213dd9955b35486a2f858d0046f60a11c168129bc6656b",
         intel: "8398babfa358ff5063b3b41eb9c11658c6042fce6fef6e398d727dc4c2c6b623"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
