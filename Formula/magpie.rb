class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6801/magpie-cli-darwin-arm64"
      sha256 "cde3bb699dbef0012b687cc8fde772f5c6f62ab21019a6346dc3c0577e6199ea"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6801/magpie-cli-darwin-amd64"
      sha256 "69fa50930b592e4c1ef9ca87921beac861e87dd1d26b5e07cf767d23ffefd28a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6801/magpie-cli-linux-arm64"
      sha256 "ec22e09f8c5ff95947380e1f0f944a5f30cfd5da98f0091f05b782cad918c72b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6801/magpie-cli-linux-amd64"
      sha256 "e55ec761712e5032c85dbc0fd4c6682b36b432485e3c591e266d85b905480a77"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
