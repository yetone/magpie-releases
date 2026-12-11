class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6177/magpie-cli-darwin-arm64"
      sha256 "45f01658b3ec70963308a8b420bc1a7b5ceccbc770dfb7e414fdc3d0032c8743"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6177/magpie-cli-darwin-amd64"
      sha256 "b62cd8c6452e0022f8ad3e75e9ed2801a7364be95ba28a03d9d36ca0010590a4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6177/magpie-cli-linux-arm64"
      sha256 "07b59121856ade9daa31caf1c1ed8285cfb3cf9433d46953bc0dd55c50aa7ca7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6177/magpie-cli-linux-amd64"
      sha256 "d60b4cd32c3fbf799d4fd8b0c431ac25af124a9642f2cf89b4c40fb6e871af87"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
