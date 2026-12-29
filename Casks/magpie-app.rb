cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7956"
  sha256 arm:   "d0040025af9bd7da80b33d94c77746889ee003cee0facf32f8cddba8f6fdbd1e",
         intel: "5a7514175513d644a754d0fd02a571b06bc0b86facb1fca53b001db2ef620810"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
