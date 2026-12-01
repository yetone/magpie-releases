class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5299/magpie-cli-darwin-arm64"
      sha256 "6eea27d5b6010f703c69df2a241ac2a1ece97676d3de4dfcf74e3c3e25faf02f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5299/magpie-cli-darwin-amd64"
      sha256 "31c6b378eefee4a7e8c77b5fea823340cc1f9db04550e2954a36c79df6e6656a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5299/magpie-cli-linux-arm64"
      sha256 "9ae4ac6aed314de7c484d5b938566c22f6e3d2aee4a10d7d8552fdf95d48af58"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5299/magpie-cli-linux-amd64"
      sha256 "491325d0eea6f62a75f48a4c9c67c2cf7be78be340afaef710910eb761bbb4d2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
