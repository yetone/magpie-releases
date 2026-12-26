class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7736/magpie-cli-darwin-arm64"
      sha256 "aef84fce72992833f639ce2fb52894ab7c55756e009a4e8fb1fa9a9f77709b51"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7736/magpie-cli-darwin-amd64"
      sha256 "7281cb66200a2836ff8e67c29e08a50131a554e689a4d62bfa06b13676db3d55"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7736/magpie-cli-linux-arm64"
      sha256 "8d83e19bbef06eae94f1c0f53acee03e3e7939a939b5f73c52a80b03df5f27d9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7736/magpie-cli-linux-amd64"
      sha256 "3483e77a12175f5cd7b96e3eae360310ac3a95e95ca362dc9889a1ae41d642bd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
