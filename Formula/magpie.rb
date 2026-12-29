class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7954/magpie-cli-darwin-arm64"
      sha256 "08a2b00012a6bb35980eca33e54fd8c1029263fc864db524f21a92ec5ae9614f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7954/magpie-cli-darwin-amd64"
      sha256 "8291d4156d53dd719ca29cbed47909d1ec05c99a1a67439ce5faa3b102f410f3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7954/magpie-cli-linux-arm64"
      sha256 "cca27c21ac188ac2b8995cf97e69f160043ffb3feacc069d887a29b2d836745f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7954/magpie-cli-linux-amd64"
      sha256 "554cfe69ebf032efb638126b6c2b4841d0a5fc461310456704fbb1c09d1a0ef3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
