class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6524/magpie-cli-darwin-arm64"
      sha256 "d9b63107ab11ccd5c6fe5f9c0083ca5468de609d74cf1d88c929139240d46700"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6524/magpie-cli-darwin-amd64"
      sha256 "6b537923958c8518789a5d3cfb15aa86ca391f2a5d0153b8fac508c0955c4a1e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6524/magpie-cli-linux-arm64"
      sha256 "de5661d1ae2cc9fc079922aa19179eccaa6dba1b2b9247cd89b7a7a8517ffe74"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6524/magpie-cli-linux-amd64"
      sha256 "b26c2d2ef702927785daa5483e2b57e4163848d0a61d451912f84142ee45e224"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
