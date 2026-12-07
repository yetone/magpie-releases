cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5902"
  sha256 arm:   "d1219ab1cdaf89a64e1aabe97bef6f1f4a2b46e4760731c58a1b2b12a25f43d8",
         intel: "8938413bee7daf6a572d26804785fe4c144eeaf4432acf4531d8f6621cc9d696"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
