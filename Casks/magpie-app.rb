cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5981"
  sha256 arm:   "6cec9f540ed04ad42d5be83dd1a16a145aaf37b656cfe4c2504742adfd75fed9",
         intel: "83b8a63902243c1160b6a40a218c4f65a13d4f436e248c908c0b7763815c4b94"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
