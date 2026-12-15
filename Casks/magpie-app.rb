cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6522"
  sha256 arm:   "4d983a06bb96d6df6394cd7f39c2bb2525242fe2b10e1191540f756e46dba985",
         intel: "fcea88e39dd88005829d76bdffe37d1d0134661ccf73c72b1bae926a8ecf6574"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
