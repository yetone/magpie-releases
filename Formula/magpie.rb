class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5787/magpie-cli-darwin-arm64"
      sha256 "4e737d8a8cbfbf0183d93feccc1f2b3d9f5f4ee11413fb8a8308148e2ba69874"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5787/magpie-cli-darwin-amd64"
      sha256 "717115eeae93016ac4575890e965c1af69927354f062e23841101a465340eaa0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5787/magpie-cli-linux-arm64"
      sha256 "f30e76766ac7bf9f7502e92dee260cd54d3db4626832d1c654038486f73eec90"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5787/magpie-cli-linux-amd64"
      sha256 "0028e2257168bd05bed114a7f634087455242bf01bfa08078773443281ec5c58"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
