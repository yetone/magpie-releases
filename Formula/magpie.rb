class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6125/magpie-cli-darwin-arm64"
      sha256 "613e62fad01fa4339b0343e8edaf5054b24bcfc4a35c0b068d2bc68a5b352e2d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6125/magpie-cli-darwin-amd64"
      sha256 "b42e67d51a9140e0464351c80bf9e97948e8dcf4c3961ad22510ab4838989c6b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6125/magpie-cli-linux-arm64"
      sha256 "b5b5b85110b932c6940521ff55503298fc73f77afcd544a9545d245a90c92a50"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6125/magpie-cli-linux-amd64"
      sha256 "4fd47c53be8b84a9ea06503cf71ba54e2a60e24fdfc89eb9386341b43adbac6d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
