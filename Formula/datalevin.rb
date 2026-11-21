class Datalevin < Formula
  desc "Simple, fast and versatile Datalog database"
  homepage "https://github.com/datalevin/datalevin"
  version "1.2.11"
  license "EPL-1.0"

  if OS.linux?
    url "https://github.com/datalevin/datalevin/releases/download/1.2.11/dtlv-1.2.11-linux-amd64.zip"
    sha256 "bbca10326690b5b1b2f7fa9a83892c3412629332626191d4b57641bb1e60d410"
  else
    url "https://github.com/datalevin/datalevin/releases/download/1.2.11/dtlv-1.2.11-macos-aarch64.zip"
    sha256 "8ecf864192c9fb39011f0f35b61aa4c7fe7b0ec05819338ae03b7c364383fee9"
  end

  def install
    bin.install "dtlv"
  end

  test do
    assert_equal "10\n",
      pipe_output("#{bin}/dtlv exec '(+ 1 2 3 4)'")
  end
end
