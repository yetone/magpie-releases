class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7244/magpie-cli-darwin-arm64"
      sha256 "f8445c02562fd2e49721913cb98f0c53c8b6ebed811d69514b28642a4d26c382"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7244/magpie-cli-darwin-amd64"
      sha256 "2f8d756074f0f0d1fb09af3210c56baa60685e895fb27b4429c5f9ccf60eb098"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7244/magpie-cli-linux-arm64"
      sha256 "12a753fa64879a6694eed75c38560a0524bfd3e571fb77d6b79027ff30713405"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7244/magpie-cli-linux-amd64"
      sha256 "d6cfd9a536d6ffcf413360edc610888343520e6d511d789f4920705bc62ae485"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
