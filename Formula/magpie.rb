class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7625/magpie-cli-darwin-arm64"
      sha256 "502fbcff46e2cefe91e270484427f012ae0682bd0b5bff7257fde949cdba1e35"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7625/magpie-cli-darwin-amd64"
      sha256 "2b26825bac0cfb34311b454650801795eb65a14354ed45854cc66c6d20afc089"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7625/magpie-cli-linux-arm64"
      sha256 "393aed67b5cc3d0521434f98727411a8f135e737637ea53288aa2e1ec0a508a3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7625/magpie-cli-linux-amd64"
      sha256 "8cf2eb0c0c42c1e66df306ff9dc2e5886c1cb70c3abc2fb82b79e56aa269a9a7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
