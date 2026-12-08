cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5920"
  sha256 arm:   "3406ba530904d27f00782a06ea3023a6b9e5e924cfd1f94b5e3c977d1513d6c1",
         intel: "72c9650a96db4e2bbde987e697f92db3e126febc34a8ec6c2e0ab85d00900cd2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
