class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7127/magpie-cli-darwin-arm64"
      sha256 "0c75a329ace2714581e07ad5e6ac4d7df181b299eaf446fa442dda44be2d0c80"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7127/magpie-cli-darwin-amd64"
      sha256 "5d91ef37ed65a8ac4d30dd11507ee9d797b9a9efb0fbb227f441ee4f7061f1c4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7127/magpie-cli-linux-arm64"
      sha256 "14daca77034beb2ece0da9fb92d978b2995f3e1cd3057a18de4eb8788fcd1402"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7127/magpie-cli-linux-amd64"
      sha256 "892b78e8d8e5f56c35c1c0e77975ab0b8bd91b9ae67f62768e93fe33f3dc00a3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
