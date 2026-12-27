class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7855/magpie-cli-darwin-arm64"
      sha256 "b02afb3e73cd7fb767660cc60370b10a5cb8fa4aff1ea0e35f11720c3a64df9e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7855/magpie-cli-darwin-amd64"
      sha256 "367cb25e28c45d6659aedfa6ae4c0f39344bc6f9d893401cbbf30ada584b4a43"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7855/magpie-cli-linux-arm64"
      sha256 "a3f7f8a935a3570b83d75e5a02a03078251118205dd958d8764fdc9dc83818f4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7855/magpie-cli-linux-amd64"
      sha256 "b60718550d9346b043ffd339c7cf58739c1518c599919c1c5c45f05034cb9214"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
