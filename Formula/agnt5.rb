class Agnt5 < Formula
  desc "CLI for AGNT5, a runtime for production-ready AI agents"
  homepage "https://agnt5.com"
  version "20261231-5628cd"

  on_macos do
    on_arm do
      url "https://cdn.agnt5.com/cli/20261231-5628cd/agnt5-darwin-arm64"
      sha256 "3bdafa8f23c33a1a9927f15de8b4fd6180db68d5e5fe0c661a5e737ed2126a2e"
    end
    on_intel do
      url "https://cdn.agnt5.com/cli/20261231-5628cd/agnt5-darwin-amd64"
      sha256 "1fc43a931691ce73731e7fafdf90b0317601b012018fc3c6998a427baed35eb8"
    end
  end

  on_linux do
    on_arm do
      url "https://cdn.agnt5.com/cli/20261231-5628cd/agnt5-linux-arm64"
      sha256 "058473b9ce627f0baacc8ede9aa8b92975c3465eb6bc0e6ddf3639f85606d53d"
    end
    on_intel do
      url "https://cdn.agnt5.com/cli/20261231-5628cd/agnt5-linux-amd64"
      sha256 "88bfa03b58853b57d4786b53c1db904a208ec82276b2115fd3e42665f4db84d3"
    end
  end

  def install
    bin.install Dir["agnt5-*"].first => "agnt5"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agnt5 version")
  end
end
