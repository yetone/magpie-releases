cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5624"
  sha256 arm:   "9153601f2165f2777beb31fdb7a62676e4cab98ecb5478e1d60ed534d11b7092",
         intel: "386ad916d9155dc3724bac5bcab95cb28b6a6d20d1bee045984441a2b8777135"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
