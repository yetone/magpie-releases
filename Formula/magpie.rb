class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7168/magpie-cli-darwin-arm64"
      sha256 "1070c99b9971e86348e0a6f319f981bf56042b3d2091def842d0ed97aec08c8d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7168/magpie-cli-darwin-amd64"
      sha256 "43dda08a7bc840c8dc3d9801b3a6e62fbd200a4212fbf0c88a1490b96895643c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7168/magpie-cli-linux-arm64"
      sha256 "4ecc39f20a70db5d8b4c2289771634b217275969ea753ba97b01e71ee9aad214"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7168/magpie-cli-linux-amd64"
      sha256 "cae6cfcc238165bd1fc75cb95a00b6538c1830b6510a847cfd2080d171d41d06"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
