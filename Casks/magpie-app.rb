cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7553"
  sha256 arm:   "45f9e429caef648d746dbbb676dd1f48711df385a93221707ad11dba046280f4",
         intel: "7fef57c5a2208a80558084d3b224257456e6f2a99d23ef1db83afbf24c4606dc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
