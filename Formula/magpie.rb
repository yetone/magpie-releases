class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7493/magpie-cli-darwin-arm64"
      sha256 "9a1b00522b682af0ec4d8e429a55921463136d19677c79d0c3c04e0d66f18d76"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7493/magpie-cli-darwin-amd64"
      sha256 "d9203399e6782cbb609a27f06be4a171107c01502d19090ee8f5f9861ad0f535"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7493/magpie-cli-linux-arm64"
      sha256 "1693cea21ab971a22842fd40e47795dcf16f1fd2412e996b131c9e3a6ebca40a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7493/magpie-cli-linux-amd64"
      sha256 "d7fd94e1c4991abc94a67e1c7253505ef7b0a7fbcf103b526c143d98531c4072"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
