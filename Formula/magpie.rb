class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6569/magpie-cli-darwin-arm64"
      sha256 "3aadf301aecb8145b3a83a9c9e48d07ec5e4474102583e7b3c3654b01e254c55"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6569/magpie-cli-darwin-amd64"
      sha256 "5551e48975359cc631ea3c1e02bededb96ddd6b6d47f64bddb5e33a986a45d29"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6569/magpie-cli-linux-arm64"
      sha256 "2558eac9271be33b814d7d8929d55db60105bcfbb2f485bf2b4b3baaacbe327d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6569/magpie-cli-linux-amd64"
      sha256 "76df3da278fb9829a98f7580935cad789972245baa9ed24206551bae9ea1d127"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
