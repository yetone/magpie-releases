class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6358/magpie-cli-darwin-arm64"
      sha256 "72b3db75945c1bb5783b8178555bdc19ada5b6205936a423bb4025b85d4f11e4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6358/magpie-cli-darwin-amd64"
      sha256 "6850203a367a96da86f8cda8e541120f2e8715a54501dbeacdf5aff3c77e80e8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6358/magpie-cli-linux-arm64"
      sha256 "e311f528ef7d84bceffb8c837a3ee92746c174e202375494ca50911287e5d66a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6358/magpie-cli-linux-amd64"
      sha256 "a7e94d3d3ff208c5e4d63880738827dbf9e2644b7c9ba7da879b7e32d02859cc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
