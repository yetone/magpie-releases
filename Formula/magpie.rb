class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7683/magpie-cli-darwin-arm64"
      sha256 "3cb7fd5346cee29742f8d37490d42d1ae516aac38b6536b16a23785037d9a250"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7683/magpie-cli-darwin-amd64"
      sha256 "5dab3f4d1523c96293f5303f9690d2409984fbff0e1bd9bcb3e052bda6be4e30"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7683/magpie-cli-linux-arm64"
      sha256 "ad941d3fc040c80d5c57748f7030fc6996fafd7501eeae0260c692ba6cdf42f2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7683/magpie-cli-linux-amd64"
      sha256 "35257eb795e69f04bec0912d2173ba0ee16e0962a301734e86e0cd0293f3cb7c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
