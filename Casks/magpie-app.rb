cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7087"
  sha256 arm:   "f7798f35440e6dbd156ace9398256f25f1a83d73b3af38521639efda5378a7c9",
         intel: "6db0419bf2ed8eb769e5c699d48276f9453e176019adf22366527e98d832bef6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
