cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7848"
  sha256 arm:   "d81d072cf8a4dc272d7a552665b23c81aa1c273214ff9e5c6173fbb6ff223428",
         intel: "4e958c9fd2a0dbbdb471aacfc24abb689c9ef335564eb018b9d5918523f00aca"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
