cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7325"
  sha256 arm:   "5a93b957d92633bcaf0327146f2f518ec3c4ecdb848715d35978d7717785d16b",
         intel: "f0c394c1ecf3fbb3333e9de4bb334ebecfd37ac0265020a5be83ba03f9fe881e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
