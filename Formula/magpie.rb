class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5547/magpie-cli-darwin-arm64"
      sha256 "235b94addabdd6257b9df3e44a6ffafe74bc14ad3a637e6d8aa21366c341f563"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5547/magpie-cli-darwin-amd64"
      sha256 "b4341dd717124bd77b734e1da7859dcf58e81a4892572351a5acb3682e196f5a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5547/magpie-cli-linux-arm64"
      sha256 "94668a7fe3ecc043023fe53dd6c85321e8f5d4abd4162b5313eb4cc12b3767f2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5547/magpie-cli-linux-amd64"
      sha256 "1d904bcd65b7f26438afa0214dd3e4a5c8078955c9c54100520df418fb6b83c0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
