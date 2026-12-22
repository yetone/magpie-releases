class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7110/magpie-cli-darwin-arm64"
      sha256 "2517204ec721932f96fc8bff82ed1b776ef2fcb74781f3bd5b25a6c0f6e4a334"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7110/magpie-cli-darwin-amd64"
      sha256 "c81173785a7778877b942b2d8d3e6774fdf4a0e3043240d6357c6fe4f74144ab"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7110/magpie-cli-linux-arm64"
      sha256 "4e2c1a00404169636c206c084471ad2221c8835f33da4ef0680399d0384a3744"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7110/magpie-cli-linux-amd64"
      sha256 "03e90c6304445e842511a95532642f4a9776f6cdb1b45cdc59e70dfed92f313a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
