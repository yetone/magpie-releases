cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7851"
  sha256 arm:   "339cb6078ad49aeae7180e397345f78e8bf86c84e5f611dab2311e91ab004944",
         intel: "05f5b715ce13c7993b568e3313a168b9428a0ada5db54ce7cecb70acacbbcfaf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
