class Datalevin < Formula
  desc "Simple, fast and versatile Datalog database"
  homepage "https://github.com/datalevin/datalevin"
  version "1.2.12"
  license "EPL-1.0"

  if OS.linux?
    url "https://github.com/datalevin/datalevin/releases/download/1.2.12/dtlv-1.2.12-linux-amd64.zip"
    sha256 "9ff5ac0a47e43eb290bfc0336d322981bd5ffaee6ce76480e368b304908976d5"
  else
    url "https://github.com/datalevin/datalevin/releases/download/1.2.12/dtlv-1.2.12-macos-aarch64.zip"
    sha256 "c906cac3394e48c349cd9d39c92acadc33e2a30e31034411f1bcac4b47c856be"
  end

  def install
    bin.install "dtlv"
  end

  test do
    assert_equal "10\n",
      pipe_output("#{bin}/dtlv exec '(+ 1 2 3 4)'")
  end
end
