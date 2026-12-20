cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6938"
  sha256 arm:   "017b61ae2569868ebd5a9c466aa494c209514c331fc0edef2a20a03837c0cdcd",
         intel: "dadfe20b09ab53cb88065d87f2326fb4efc4602e730d5e94c354564e3bf8f6e9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
