class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8018/magpie-cli-darwin-arm64"
      sha256 "e1861c4ae150f084b89ca015c4051de8550f190309def057c415035bbd9b3277"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8018/magpie-cli-darwin-amd64"
      sha256 "d405b10493c932018c7868a959b15c42cd9e8e0bfa8baac3b900e78e75698966"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8018/magpie-cli-linux-arm64"
      sha256 "f69add5d8dbc21fe06734bfd573df4f2025087f8d9b733d053513742e199afbd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8018/magpie-cli-linux-amd64"
      sha256 "3fc2ba9e96243ae835da41b53ea34b57ee9503dcb10aa3216160fcc3a7cc04ba"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
