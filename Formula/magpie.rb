class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6439/magpie-cli-darwin-arm64"
      sha256 "21bf1a3e69bd5022811ec3088bd4c224a27f5cecd9b6c58731196878c01357fc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6439/magpie-cli-darwin-amd64"
      sha256 "589c94b91f1875264eea9c9fbb00c2e281fc92924e7616c6ddef3f3ffdb75f71"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6439/magpie-cli-linux-arm64"
      sha256 "352f64a415ed6b68bf67654d78590c9a843ee0b0c3bbc262f7fc8197185b0913"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6439/magpie-cli-linux-amd64"
      sha256 "e9e7090b6cb1f058a94d6fa417fc6bcf2fd03359219abc79c43d583f8c822cb5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
