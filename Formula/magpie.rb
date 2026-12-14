class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6469/magpie-cli-darwin-arm64"
      sha256 "520ad21b003b072d8d211ea245ad354fddf2f55b2839ed729cd115dccb01d75b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6469/magpie-cli-darwin-amd64"
      sha256 "3fd1baacb92552ed14608d8fc9392d5455e10a58113ca749bd6656c4abf11aa3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6469/magpie-cli-linux-arm64"
      sha256 "5ea500d0e81d237ec34d729767dde2841fc8acfdb215125348d57a5cbe262f7c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6469/magpie-cli-linux-amd64"
      sha256 "a34f7abae731922c48dab114bac818e0bd5d9745dc674712400c5a641b0ead41"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
