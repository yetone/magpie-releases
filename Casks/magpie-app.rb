cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5993"
  sha256 arm:   "e57dfc3904ae979ed84c7485a7a78fee4fa28e22713bdc6bd94f909d1a8ff918",
         intel: "ae9b5230a93cc054a1527a4ba40b3ac9c68fc45320e993a47a403c72a60b406a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
