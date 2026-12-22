class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7120/magpie-cli-darwin-arm64"
      sha256 "4e2e4725e7d64499b74fd238087cc8c82be950f320fb9bb3e3aecc2156d8ec96"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7120/magpie-cli-darwin-amd64"
      sha256 "55c01c55fa889e63b418185b29a5c30acc148a386215fea2f0f1a176026a519a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7120/magpie-cli-linux-arm64"
      sha256 "5cf92494972371c6a2c5f2861dfbcc1fe458af23448eac42492ce387c97b0fe0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7120/magpie-cli-linux-amd64"
      sha256 "30086a467c7045b1b7f25af7f4e93e4e47b6191a2b0cd777d47d9468458c0afc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
