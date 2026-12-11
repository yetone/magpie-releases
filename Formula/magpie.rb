class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6226/magpie-cli-darwin-arm64"
      sha256 "4d4924195229f0eaeda1025704e1d209189f7b45e037e02cdd08ad5786edc062"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6226/magpie-cli-darwin-amd64"
      sha256 "e9c53ee6cf9c9694704281243286e6c4d4492d67be7c13e5d5bbde35f2d9eb36"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6226/magpie-cli-linux-arm64"
      sha256 "efae42cfbe089041b97ec051d84ab7d3b7b1b99407bcbbfe922129f6236a3f99"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6226/magpie-cli-linux-amd64"
      sha256 "5cabf276e60f4440b2107e0adf0fe20561c4611b56db3c54c0015e252bcbb8d5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
