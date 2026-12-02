class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5414/magpie-cli-darwin-arm64"
      sha256 "1123ae21657ca107e1becefcdd1e3736006958c14229b061866552b0c35eebab"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5414/magpie-cli-darwin-amd64"
      sha256 "e26ca3d087760ae326576826e804cb7bbea40679c03eab9b3f600793dda67476"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5414/magpie-cli-linux-arm64"
      sha256 "e1df421f0d614fef8395787f4d8758d136c772b3e96255bcadec0886c4a6b131"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5414/magpie-cli-linux-amd64"
      sha256 "820ce47c9223f4582272f2ec49ff4dc6c426c26a56a4e0fb4f966010744dab89"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
