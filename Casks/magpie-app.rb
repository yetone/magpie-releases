cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6334"
  sha256 arm:   "b51bc70ebc02f0f68635ee49e79d539506fe8e4759b82fc0ecac45e8eb41bf19",
         intel: "6b91073a74899d8a64bb4cf64a9a16cb4ff63e226bdf81ab7ff8653ba155ebd6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
