class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7387/magpie-cli-darwin-arm64"
      sha256 "7ab54869fdbf7ee52727a74d91fe3e3f2b65b0ea6102884af36373435334b014"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7387/magpie-cli-darwin-amd64"
      sha256 "44b82d3a696245f4f398475f5e494dd3219a74748d0e5430fc6423d52a19d75f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7387/magpie-cli-linux-arm64"
      sha256 "be1972c5d7142f0255da182eda3333c887a8604c2efc6d24f5f566a341d41e62"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7387/magpie-cli-linux-amd64"
      sha256 "a6bba82f090b4ad3cb94ae42a1ca6b235ff8685787528287b53fafb50a757709"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
