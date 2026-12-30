class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8066/magpie-cli-darwin-arm64"
      sha256 "8da4ddc9c08ff8491ea328ca6b63ab4b560f7c20c233825e86d3247c2ececdb2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8066/magpie-cli-darwin-amd64"
      sha256 "35f8d4f38a92670eb7812473b3075fd8abfff380172b9f3f6d7a6466e44dda86"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8066/magpie-cli-linux-arm64"
      sha256 "8c03b34b4c0e72d553f7a37ce22457f7429482f1c17108e01813435dcd059540"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8066/magpie-cli-linux-amd64"
      sha256 "1f8ff2649ac73441b97ee20b396125c99aba2ba1b1b0854d475ab0ac4c6081e2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
