class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5576/magpie-cli-darwin-arm64"
      sha256 "5a2b7d8fcdf607828f9a29d588dfe79918e69e2454efb0d18f0f07a1f61e2e2b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5576/magpie-cli-darwin-amd64"
      sha256 "ab8798b22ebc1171695c8de8df511d053bc7d43df603289db7085a392823319c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5576/magpie-cli-linux-arm64"
      sha256 "12954d5f92d3a58bf7fc31de2d9e193d735c0154cfb2d2b834a832d9a6fb3aca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5576/magpie-cli-linux-amd64"
      sha256 "440ffaccc82320a583eccf36c4d0318642d164e1db53be86ddc59bbd9ac016c3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
