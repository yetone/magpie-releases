class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6789/magpie-cli-darwin-arm64"
      sha256 "c30be06a285903404401770b59365d1e6c0f0beaebfeb05ed9b378598332021e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6789/magpie-cli-darwin-amd64"
      sha256 "cea2cfea22994ab409a98a4ff46cdb8b798495c1558472fb7d4ed28c0ce19a20"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6789/magpie-cli-linux-arm64"
      sha256 "db6ba060b496e4eef521735e5b9ad3e8508f6695e9b7118d24dc5dcd771f8f96"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6789/magpie-cli-linux-amd64"
      sha256 "92c730300b93d63aefd7170a8aa233be714cd9aeb43c3a2e9b2e6e9901af58cb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
