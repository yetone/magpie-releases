cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7208"
  sha256 arm:   "00e060006d6598dbca8142092c7586d35542a57030fc0ace84f0f71bd55ddfc5",
         intel: "6a2476f81210422341a191251e1e533943f942ec4bb4e22020326e40ee93481e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
