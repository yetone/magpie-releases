class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6959/magpie-cli-darwin-arm64"
      sha256 "78d9631e8623db9cfc103938a755ebc3bbf8708343d237d73a839d199c08d68c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6959/magpie-cli-darwin-amd64"
      sha256 "bf9312e8fb69200bac0ecb68947b93ee1e15b1fb864260d1613e042b8210237a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6959/magpie-cli-linux-arm64"
      sha256 "9f0151ea719174035cb030ed4aef976e8d5b91e77e09a9f53f4cad76a6f32794"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6959/magpie-cli-linux-amd64"
      sha256 "9776450f08385a9d6f1894bed6b5a4df54751df76d095d30a952dd6294487505"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
