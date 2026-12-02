class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5386/magpie-cli-darwin-arm64"
      sha256 "1445a58c9b8fc2908ab2f53085b5714ac25b1c147b28d4d856cc58d1e1c16169"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5386/magpie-cli-darwin-amd64"
      sha256 "30ef7825f425596eec5c73f5ba72703ce60d5a4694373dff228dbfde3875ec51"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5386/magpie-cli-linux-arm64"
      sha256 "5a84d5319397bd1a22f1f0454e50dc3911d641a4009b612213c05f59e0008720"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5386/magpie-cli-linux-amd64"
      sha256 "bf987ec85a4e14fbfa261524cd6d9ae45f18af4ddfc35735b15d0e1c2afa7f34"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
