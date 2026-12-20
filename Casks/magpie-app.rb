cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6893"
  sha256 arm:   "e6cabf33cb9c231116df1c178466c38f40ad8bb7ef33d149db7778d61be1d0dd",
         intel: "acd021bec89fd0b9fe0bcf2653c903f1218c6fa8fc73d3921be5f982d53a97c6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
