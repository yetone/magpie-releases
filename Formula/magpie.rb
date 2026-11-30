class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5207/magpie-cli-darwin-arm64"
      sha256 "c887932b5af59c11363e22ca3360affd4e604c6d4f8c6397f6e63625155a0e08"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5207/magpie-cli-darwin-amd64"
      sha256 "0f9b9a06f73255d487dc6e23f0d1e0d4fb3c14e7a663e2cede2909192728339f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5207/magpie-cli-linux-arm64"
      sha256 "e4b64d0515548b0f094e175282f3bede08bf54d42d4567944f4a129009549bcf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5207/magpie-cli-linux-amd64"
      sha256 "d298982585423810f086de0e332c6c7d162258c8495ddeaef530262c442a1c01"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
