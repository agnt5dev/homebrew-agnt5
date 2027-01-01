class Agnt5 < Formula
  desc "CLI for AGNT5, a runtime for production-ready AI agents"
  homepage "https://agnt5.com"
  version "20270101-e62720"

  on_macos do
    on_arm do
      url "https://cdn.agnt5.com/cli/20270101-e62720/agnt5-darwin-arm64"
      sha256 "e56585668f2cf0ab5ffa7713a23d55285fa08c7bbd5f21b313602b5595a1b670"
    end
    on_intel do
      url "https://cdn.agnt5.com/cli/20270101-e62720/agnt5-darwin-amd64"
      sha256 "830d8e52f4f08349bacc2b80342e73bc6b45871925edc43a8934e5b6ecc2c867"
    end
  end

  on_linux do
    on_arm do
      url "https://cdn.agnt5.com/cli/20270101-e62720/agnt5-linux-arm64"
      sha256 "a816b36f597248b0178e7c24b4dfb99d7c0b1bfcddae0364e8df9313aa45fe99"
    end
    on_intel do
      url "https://cdn.agnt5.com/cli/20270101-e62720/agnt5-linux-amd64"
      sha256 "423de59602f41d4eb8b8d9a2cafe8f91552cc91464936c0d49273997174d9ec7"
    end
  end

  def install
    bin.install Dir["agnt5-*"].first => "agnt5"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agnt5 version")
  end
end
