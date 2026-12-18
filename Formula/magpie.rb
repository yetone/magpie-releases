class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6675/magpie-cli-darwin-arm64"
      sha256 "498dfcbaad836f630bd214fe716abcdf493bfd09d8e05adda3cac37d2fa5e786"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6675/magpie-cli-darwin-amd64"
      sha256 "6289590ee16c92bf4845ab87870420c7273d544f99403b0b744d4fe40f2be0ec"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6675/magpie-cli-linux-arm64"
      sha256 "af1c873a536b9a21f3ae138e1ba04dd7e3728ce8436325745c19b08bcca0715e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6675/magpie-cli-linux-amd64"
      sha256 "b07909bcc62d24ee971d2c9d8472e54a60b82a44b1b225729f9f0f17e6147e29"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
