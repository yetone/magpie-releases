cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7913"
  sha256 arm:   "1bdb3883fb116d37591ff285a9d42e645cd34e7632d7fcbabb4aa978cbc3fd5c",
         intel: "b2f5d8773c4f9aed2ba89d5a6768ee2342000fd28de136df29f6a2cd07a9baa2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
