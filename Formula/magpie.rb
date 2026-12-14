class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6478/magpie-cli-darwin-arm64"
      sha256 "72dabbedbed9ed91e26e2c771a3910aa638f52da57d4fa16cc66d58b8d198e4c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6478/magpie-cli-darwin-amd64"
      sha256 "2a2ab26afcc1b35aee85e8626ed9165c5960f1d463bcb3bbdfd7d28edc780524"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6478/magpie-cli-linux-arm64"
      sha256 "b0ad8e1d968f445605fef34cb81bebe874ed979ee4e512ddd99b574ac2c6af54"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6478/magpie-cli-linux-amd64"
      sha256 "ee6f0eef3001116ffedec0ce9bf8c8fa30f26d55fa7f85feaeb8814e1fffec0c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
