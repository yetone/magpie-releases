class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5425/magpie-cli-darwin-arm64"
      sha256 "fed8ac7ea7df96af1c728c47b1918d42994151b9d2d2c4324ad52ae815c3c539"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5425/magpie-cli-darwin-amd64"
      sha256 "9e3e2a8deea3dac89dfbaddbe1f34d2790141b03f5ab00de1096c9e2aca3f526"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5425/magpie-cli-linux-arm64"
      sha256 "3411ae972aac9134363a23b6cc38ba98c265dea99536da95edfd4dad1302b459"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5425/magpie-cli-linux-amd64"
      sha256 "b123378fe5d2a1552ce80828523c539de2ecf2a97ceb81ed8800e7214c0efc52"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
