class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5115/magpie-cli-darwin-arm64"
      sha256 "5cc0c1eff283fde0e5894e0f1746e47b435b9063eb55d230636b4ef2e0b07d49"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5115/magpie-cli-darwin-amd64"
      sha256 "3b31c36c8f1a662fc93d639059b13dfa006b001a79b41740e8661895ee638b9b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5115/magpie-cli-linux-arm64"
      sha256 "f43320f58f48888c6a26df877a50844a32b0dcfd9e0fa519b42351318b4a8eff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5115/magpie-cli-linux-amd64"
      sha256 "9ebc013921ab3302f5fa4d52f44451e546bc4fafd0245f0f12851dd1a0daac09"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
