class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7220/magpie-cli-darwin-arm64"
      sha256 "375707370fa22e2095a3d8ce958353527ecea4994ab1ec6f6af83437c0befc80"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7220/magpie-cli-darwin-amd64"
      sha256 "e126c040e11f4cd163fc195650b2b56b115f26c86d9d11f4587a31ae36101cf4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7220/magpie-cli-linux-arm64"
      sha256 "0e1f51007feb6db17df61c3377999f761cc4c9791588c325a88726a97335ad19"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7220/magpie-cli-linux-amd64"
      sha256 "7fdd689cf5fcabe6ab5727db47b7c0b55599e4fc439005dc285da7752edcdba1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
