class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7253/magpie-cli-darwin-arm64"
      sha256 "fecff78026e69c94cef8665c4724388813e084cfca8efcb311b36ce9f2db661b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7253/magpie-cli-darwin-amd64"
      sha256 "84e21786665baa596c489c3a23d799399431ada526d8cb542f2ba1939d1a85c7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7253/magpie-cli-linux-arm64"
      sha256 "4cfbddd3e8e9365061eedf6b91c5cc2569266fcacc35efa9048d576e9455fd2a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7253/magpie-cli-linux-amd64"
      sha256 "c20fecbef4271f317f2ece945ae138b8f5ab84479e2888156328fcbb62686d48"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
