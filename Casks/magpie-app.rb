cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7076"
  sha256 arm:   "8b407dde3c373585a01030332ef6a55b0602b66bef0104303df41cc6aca737e9",
         intel: "2816bd3a4abb5b73622c6fe19408cedc03a7aaa47d233057ebf9779cc36d128a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
