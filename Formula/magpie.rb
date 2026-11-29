class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5087/magpie-cli-darwin-arm64"
      sha256 "080824d9c2bd8494890d9660b9f86c0ef7eec0fe50829693dc68bf852c2afa5c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5087/magpie-cli-darwin-amd64"
      sha256 "89e5b46a02d80ed41dbbc559ae33891b7a1ad5a47ac80c9d2375ac85a0ada20b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5087/magpie-cli-linux-arm64"
      sha256 "dd4ce9ad709b284f20d4b74d57851d493b633baaaa9e1ec88c907327e8395917"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5087/magpie-cli-linux-amd64"
      sha256 "14d453bd22a576b0e7ad5bd517e9f5cb26410dd07c850db62901cb57ae8938a0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
