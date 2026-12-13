class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6370/magpie-cli-darwin-arm64"
      sha256 "789e2abe506e59836d3aed41de66092e68fa3ed2ab7bd25b945a2478922b5dd9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6370/magpie-cli-darwin-amd64"
      sha256 "440b66188d06a29f4dbcc84a850ec0cc51fe6d919cb01477d9a9a075a97f454a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6370/magpie-cli-linux-arm64"
      sha256 "d631992efb37a68642ae949c1d556b5dc886778092294c876339ce96a8f87418"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6370/magpie-cli-linux-amd64"
      sha256 "1bd9ae480b6426a94569dc05a04cc7ed7963efb12ad3febdcba6d8af0a9399b8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
