class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5863/magpie-cli-darwin-arm64"
      sha256 "9b1e7c77e11ae560c3a46ff11fc5a51e04db7b30a2af73fe75418c82599d83cd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5863/magpie-cli-darwin-amd64"
      sha256 "ea0b4a17bd6b9b63754e6a2e534f173c10a23dea32888ffdec7a1185742e5155"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5863/magpie-cli-linux-arm64"
      sha256 "e8a018a1a69e73b5563789fd6bed145a3146aa2f4bbef405a93e5e3a7d00ecbf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5863/magpie-cli-linux-amd64"
      sha256 "c6f62bed9b5fecbba3ea3dfa8fd280a3ec8b84494f7fa847b90fdbd3cfef428b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
