class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8136/magpie-cli-darwin-arm64"
      sha256 "37dedc6d89e635e62b54b2df742aa1ae559f84a9159a7f129e4d97e0b61ff449"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8136/magpie-cli-darwin-amd64"
      sha256 "43fe22e45937919ce14e7abde00f70263fb61997ed09dd1e99f0a98dcded727b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8136/magpie-cli-linux-arm64"
      sha256 "e6c52485f4013bc552b7f9eee46501e9ad1de3faefa866cb0f063b7d2a4f5541"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8136/magpie-cli-linux-amd64"
      sha256 "018a10992fde84e88a68c25fdb285319a9473afe4b579abe3ce73c75d4e7477c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
