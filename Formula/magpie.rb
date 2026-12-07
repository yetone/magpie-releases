class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5865/magpie-cli-darwin-arm64"
      sha256 "7beda11a33c07de34924e7acdb08ebd372b2bb99699896c783f973c2975b852e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5865/magpie-cli-darwin-amd64"
      sha256 "720b431e00b22b124f9c92f6f624a4fa07a8998d072124b9630fa2085705a5af"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5865/magpie-cli-linux-arm64"
      sha256 "6d8944640a059c3c0d644ca678fa4fd88ce41bf2acaedd0f7202c581a49e01b1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5865/magpie-cli-linux-amd64"
      sha256 "fc33a1656f31e142c8207634c7eceff2eb8fd6f0e14daaf1ebbbccbe372fc89c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
