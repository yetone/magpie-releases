class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7744/magpie-cli-darwin-arm64"
      sha256 "74eb46682dc93a1a2833b0f99bb61ec153616884fa38fe39096fc43693e31101"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7744/magpie-cli-darwin-amd64"
      sha256 "e1bdab492703f35bc5447edbd5a8482296edb67368d59bbaa5863eab6082f3e8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7744/magpie-cli-linux-arm64"
      sha256 "89a4e3467bac6f7aaf4ebbfaaf76aef545ddb74cf65688f6bed7bdd4d98ec783"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7744/magpie-cli-linux-amd64"
      sha256 "c80b39b6fdd41873f715c414bb7595036a95878ec97ef2b0b600d0634b9ae854"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
