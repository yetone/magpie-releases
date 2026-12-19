class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6831/magpie-cli-darwin-arm64"
      sha256 "a6441c0abbb8731081f9810ca72575be3d34cd66bde44b11ab27ffd1e9d52a4b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6831/magpie-cli-darwin-amd64"
      sha256 "5864e7546643064e2f51be73211e2c22b566bdb4671e2035bc0b562519b9bcbd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6831/magpie-cli-linux-arm64"
      sha256 "cefca7a950658582b2cd00c3d2837ee8c62c3d98b3b09fc6b5e472287220908f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6831/magpie-cli-linux-amd64"
      sha256 "28c6c6ac295e772ec7718856bd2aafe427448b75fe71a58d49e8219443e7f7d0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
