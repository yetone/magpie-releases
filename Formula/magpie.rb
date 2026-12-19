class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6791/magpie-cli-darwin-arm64"
      sha256 "80af320aa8b7fc7d9472bc2e50bf05adaa8346287670335b8eda0db7c1abab03"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6791/magpie-cli-darwin-amd64"
      sha256 "53ffa091f1aecf71b3f34254fbe466ef75ce40328a5ae27e7ebba47e71f08a01"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6791/magpie-cli-linux-arm64"
      sha256 "c11c54237edf81d49afbf088b2d51be107dfe820160138d92fdd969468a2247a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6791/magpie-cli-linux-amd64"
      sha256 "e823f3dfa562af8ac9f18ebc2f9706e1d6ae076f087071a32baef9fbbf13f579"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
