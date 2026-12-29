cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7977"
  sha256 arm:   "db6eb9bbf24bb2ef51a0c68a1501af641079a520d022848c364611cbb5fdb25e",
         intel: "077edc53e2c776ab671a83a2dfeda13d9c7115a12e3e40ca0034a5f3739fb12c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
