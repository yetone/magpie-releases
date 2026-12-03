class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5500/magpie-cli-darwin-arm64"
      sha256 "4631073c7f51e45f5f4e1a0dadb8aeda2827e3905bb39afe0917993c97578bb7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5500/magpie-cli-darwin-amd64"
      sha256 "1a608445c45468d39258b38a8531c9fe62649626c59887e6ab19da8ea146b6e5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5500/magpie-cli-linux-arm64"
      sha256 "749cbfa692c033d198352b57b49f3c260d6fb60d5690e411c4e734e35a4fbf4f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5500/magpie-cli-linux-amd64"
      sha256 "75fdb4a8ebe1abe49d1742128bbac0902a5969b20024544a99ef3858bed04f02"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
