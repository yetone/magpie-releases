class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7686/magpie-cli-darwin-arm64"
      sha256 "455a6792bb6fec532116d83b18fb46f8830312ecb61f8285104f84e6cb507208"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7686/magpie-cli-darwin-amd64"
      sha256 "c4e815730c043819d02812cf14ae47c9902a6d36c226e17ed63ee725cee1b56e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7686/magpie-cli-linux-arm64"
      sha256 "e15da565ea6e0f94d6745b7d544a4043e3059344ec23dbc9f287bc7973ef3e3c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7686/magpie-cli-linux-amd64"
      sha256 "1e68e8e2653f0e3ab4907b359f69f52aeebabcbd9e720e77fd35edf0caee58ff"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
