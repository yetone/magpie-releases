cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5409"
  sha256 arm:   "535ff7e0148826007af44e95f3215d86f7090b814fc32afb23bc3280718a5e92",
         intel: "8ca9cea9063b57c02cad416cd177ee55e3ba4049a61d73ddebe24a3fadeddabe"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
