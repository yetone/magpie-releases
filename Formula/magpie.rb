class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7834/magpie-cli-darwin-arm64"
      sha256 "da534afd2a3a68bac66f78887600dd468f4f81bcc85ab3a7f079d1056b4a5a72"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7834/magpie-cli-darwin-amd64"
      sha256 "f7f4a41a8adf4b69f4694f9650f9d6d22df9752548036f3cd7a081d0313a4f1b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7834/magpie-cli-linux-arm64"
      sha256 "c102c622200b5671d0dd930d62f2127678738c8e8d969b643e346300bbe0cd50"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7834/magpie-cli-linux-amd64"
      sha256 "bbc8a533a609b97d45f956a34711a31179c196c7d33e3d0537354b93af9dd9e7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
