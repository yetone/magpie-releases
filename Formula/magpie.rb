class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5531/magpie-cli-darwin-arm64"
      sha256 "7f2f33732a92403a7e38823213be47747b4a717bc938a96df12d0625a79f4b97"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5531/magpie-cli-darwin-amd64"
      sha256 "b41636a482e98503d211a8f3607bce2aeb1c4560df10b6572afc9d1f59165051"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5531/magpie-cli-linux-arm64"
      sha256 "dd704daa3488e1a43820e397a52a4f3610de69f45c1c6b7fa9af96b66ef04962"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5531/magpie-cli-linux-amd64"
      sha256 "3f4c41d41d81f5443061850f55b2bfc7c835ed9dea9dc9f8b3ae9a1463e7351b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
