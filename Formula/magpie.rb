class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6624/magpie-cli-darwin-arm64"
      sha256 "a29100b484d92298673668b969c5fcc6f2df908165881857b645df2e9849b019"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6624/magpie-cli-darwin-amd64"
      sha256 "14098630179aa33c9b54ba94ebb342340d94285c97b8c43e5899fbc0b94cc724"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6624/magpie-cli-linux-arm64"
      sha256 "d06c7694726059a53759c45c72cf5312eca83b5cdf373d9c0f834f03b7728a3b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6624/magpie-cli-linux-amd64"
      sha256 "f88752361d120ecc73b888815dfedb832bcb35c6eae4f031576ac244443efdc9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
