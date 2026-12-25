class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7689/magpie-cli-darwin-arm64"
      sha256 "fce8dc91c42795925295f4f6e197a8bff1ab0db278d12aaa5272d1de53e11c36"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7689/magpie-cli-darwin-amd64"
      sha256 "8d4491294d02c89df10f628c729113140717bb7c0b3a41aced473c25c7688b0b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7689/magpie-cli-linux-arm64"
      sha256 "1fb9bfb721bd8a03ee6e0cf3fb9bdf24a115beea6f59ff9be834d5cdf3ee48be"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7689/magpie-cli-linux-amd64"
      sha256 "c44972d8ceea94cadb48133cc24eace7f8c136a1546d909402710526d698b02c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
