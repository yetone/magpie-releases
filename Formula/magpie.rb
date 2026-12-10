class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6096/magpie-cli-darwin-arm64"
      sha256 "bbb3722cd9cd2dee703610efbcb0ce9834181ed8747cf5851b68e8a1423588ce"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6096/magpie-cli-darwin-amd64"
      sha256 "2759662bfd8a0dfb6dd800e907bcaa816c8dc3649434eb9a749b23ce20856f15"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6096/magpie-cli-linux-arm64"
      sha256 "dbe6d727e5f22a42e6c546398507dbfcfa92a04f31c5dea6947cf3fd5766f4bc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6096/magpie-cli-linux-amd64"
      sha256 "11d4c67c1091f603f328a4ba1bb14c72a5f2119498346c02325c72de0bf467d5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
