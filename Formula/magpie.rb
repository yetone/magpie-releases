class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6101/magpie-cli-darwin-arm64"
      sha256 "0abb1f671a29199469c68a61e1660b13bde53f1d8ced3d4b4cbafdd4948b2233"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6101/magpie-cli-darwin-amd64"
      sha256 "06c53893b5a5038832db3fe2adcbb7a8eb943fc245195cf1eb567f1d05cfa154"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6101/magpie-cli-linux-arm64"
      sha256 "064c38df2400d2fe8d78fc48bf9c36979daa3b21fe2c4b456e334d4276c350b3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6101/magpie-cli-linux-amd64"
      sha256 "e42c648dd56016c8990b433d3471e81283e3f808a9520f0173e1702efed4570a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
