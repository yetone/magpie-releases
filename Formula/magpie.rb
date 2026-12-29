class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8003/magpie-cli-darwin-arm64"
      sha256 "7c896974c1d2329ad10a338eaf3f06cad5767861e87e24e26366af6d285d30bc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8003/magpie-cli-darwin-amd64"
      sha256 "1a3d61ebcf29954cd20fc3edc79b90250fe8b05a9d138d1386f0538e610d4ce5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8003/magpie-cli-linux-arm64"
      sha256 "91e4a79ba8df1e03cbe0254fd936895a7ecc535b83d3c2824bdfe8f4949ba42b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8003/magpie-cli-linux-amd64"
      sha256 "5156e1607f8891e1dc0485fa7920c1f0b892ef072c57adee0fb7cda6688ff7d9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
