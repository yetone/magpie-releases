class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5705/magpie-cli-darwin-arm64"
      sha256 "3189b5c6f924cece0698d6f2006b0708f335420f391bd418a411e05d1978615a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5705/magpie-cli-darwin-amd64"
      sha256 "afd838a1fbc638ee93a346aff2ea933362e7c7a9dd2f18dccae9da1c1fac9852"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5705/magpie-cli-linux-arm64"
      sha256 "a91f448c621d764a0fa767d00bcefad0ee1209e74d3e19e95d17a6aab375e020"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5705/magpie-cli-linux-amd64"
      sha256 "68bc3ee351aa77c1cd8356516b3de0688e99ae2b1f5e6cedfd4818274e536d33"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
