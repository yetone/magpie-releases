class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6021/magpie-cli-darwin-arm64"
      sha256 "d4e63ff2655459762334e9ded20e7edf2fd6098ced45704c23aad55e98642264"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6021/magpie-cli-darwin-amd64"
      sha256 "38b27293b0d8e0bf3e547168fcb3a60afd969abf077e6586d613070139d5d02c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6021/magpie-cli-linux-arm64"
      sha256 "836da988f527bdeb82c4c700d39efbdd6a739fd76a999eace1b0ee4e78cbe333"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6021/magpie-cli-linux-amd64"
      sha256 "81ab5f8d40119ff7966a1b930ddd21d23592a8eacd9828afb7f50fff75fcce4d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
