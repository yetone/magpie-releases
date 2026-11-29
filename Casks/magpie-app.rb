cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5118"
  sha256 arm:   "1ec627b90a49ba3e5b5303e5d421f890e6971116ac411e343e78c399056efad9",
         intel: "f7189144bcfab0d5c3f2534eabd10d21bc3d2ab2aa7d6a17e9c71357db9d050b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
