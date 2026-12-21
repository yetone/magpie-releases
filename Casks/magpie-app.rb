cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7022"
  sha256 arm:   "cd41625b69ac553bba8d58b812d4d859a6aee04ec534b2c6d488861b310ebbe1",
         intel: "47b05e1d914daf10625493844f64bfaef62b210d529e13e3381ea415d1df713b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
