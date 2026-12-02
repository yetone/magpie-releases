class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5437/magpie-cli-darwin-arm64"
      sha256 "3aaf346cdf42d267eee3be99d30776ae1c02a9f385ae7993528a00e3c2790c50"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5437/magpie-cli-darwin-amd64"
      sha256 "e962fbeed6ece2006cc2f0ee05de5dbca87b59f2ccfc7345fca9f9880cc7e532"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5437/magpie-cli-linux-arm64"
      sha256 "12899dc962a7c3b13d62a99b98c9e11d6eec81b223ea1cb68f97254ae8a08a4b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5437/magpie-cli-linux-amd64"
      sha256 "ea5925989d7d48ac842741dc48c9780e13bf608721c1fb16f4206bc277a47761"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
