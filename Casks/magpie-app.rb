cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6583"
  sha256 arm:   "9db4e7b26d29782eaa8e4371f02022ac2b36110db7396e812f8c4f11c551bb1c",
         intel: "ff3cc423400c5b7a638ddd55008650e1eeb7eb012041e3c76a6deac11a77b042"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
