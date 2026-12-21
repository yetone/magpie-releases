class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6998/magpie-cli-darwin-arm64"
      sha256 "e472b73fc7618eb70766e253dee6ad8abf0721b5f972b64889f8e06e253ca2be"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6998/magpie-cli-darwin-amd64"
      sha256 "9c5b5a9bbd554639e4edfa1f47bd473cb47fac64cab2674a087e58bbbec99e91"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6998/magpie-cli-linux-arm64"
      sha256 "72ff39f251f61dc4d491b46a7785ed7054f3d2e055759c225110f26083e37cdf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6998/magpie-cli-linux-amd64"
      sha256 "b9b6769c259254983d1ee60b7472c09735afcb2274fd9a696ebe4ce7cf443e7a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
