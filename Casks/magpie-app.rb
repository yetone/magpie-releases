cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7752"
  sha256 arm:   "18d4bb80a08934cdac6d10d37587e0081b5b557fd0bf5fe8d049b39c05b17dcd",
         intel: "a8b955cdce1dd0f234d1e99e91210d84e9d3b248586d06243c1ba480700c09d3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
