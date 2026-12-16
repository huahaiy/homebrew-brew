class Datalevin < Formula
  desc "Simple, fast and versatile Datalog database"
  homepage "https://github.com/datalevin/datalevin"
  version "1.2.13"
  license "EPL-1.0"

  if OS.linux?
    url "https://github.com/datalevin/datalevin/releases/download/1.2.13/dtlv-1.2.13-linux-amd64.zip"
    sha256 "a7637e60aeadc09f7cf13eee0d16b7ea15c5c1917923751dd74ff8cce9f7d636"
  else
    url "https://github.com/datalevin/datalevin/releases/download/1.2.13/dtlv-1.2.13-macos-aarch64.zip"
    sha256 "1554002c45f245cb944f6c0c72944b53c55d4daa8ebeef0f2103c4a414fa71ca"
  end

  def install
    bin.install "dtlv"
  end

  test do
    assert_equal "10\n",
      pipe_output("#{bin}/dtlv exec '(+ 1 2 3 4)'")
  end
end
