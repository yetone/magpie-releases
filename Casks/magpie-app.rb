cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7506"
  sha256 arm:   "5133372f33983c4137a110b2ff3d6ecd8bd6afb0e291815511dce29bbf7db5f3",
         intel: "9892b79438af1c4ad57da8b406d560edbd427f9c6cf761f7d614981e535c7df9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
