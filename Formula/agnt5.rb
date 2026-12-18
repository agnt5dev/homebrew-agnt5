class Agnt5 < Formula
  desc "CLI for AGNT5, a runtime for production-ready AI agents"
  homepage "https://agnt5.com"
  version "20261218-24b0c4"

  on_macos do
    on_arm do
      url "https://cdn.agnt5.com/cli/20261218-24b0c4/agnt5-darwin-arm64"
      sha256 "2deb13a1df2cfa19aee38353645981f6974feafba23bdf67035041f3c34e4883"
    end
    on_intel do
      url "https://cdn.agnt5.com/cli/20261218-24b0c4/agnt5-darwin-amd64"
      sha256 "2964ace2b53b57ae8640c8be9dff3ca69162f07f5545a3741b338d0c36bffe3f"
    end
  end

  on_linux do
    on_arm do
      url "https://cdn.agnt5.com/cli/20261218-24b0c4/agnt5-linux-arm64"
      sha256 "7755ed2480f01a8162d6628b87c41fc4ec323d7a9ecfdf22c521223dfe01bbd3"
    end
    on_intel do
      url "https://cdn.agnt5.com/cli/20261218-24b0c4/agnt5-linux-amd64"
      sha256 "1ad8a9239c9d895d608c0beeb84b93bc79429f0ca4e95bda032ca608dbe28ee0"
    end
  end

  def install
    bin.install Dir["agnt5-*"].first => "agnt5"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agnt5 version")
  end
end
