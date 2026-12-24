class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7347/magpie-cli-darwin-arm64"
      sha256 "f99133894e39781b4d3aa20029098a696ed6dc8af4f7f358321a915227bf1fb9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7347/magpie-cli-darwin-amd64"
      sha256 "ede8905c71636c8446c39e7ce7fd59224e32134f12cfc50f2b4e03b5b1c3a38a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7347/magpie-cli-linux-arm64"
      sha256 "14f793c67e2e16c9da6996e7b3cdc17600dda90c71fe08140774ff50a30b0941"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7347/magpie-cli-linux-amd64"
      sha256 "8e190f64c7ec43a2f9905be36edebdf008131f9afb771879867b419b0425cf7d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
