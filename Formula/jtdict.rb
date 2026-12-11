class Jtdict < Formula
  desc "Command-line interface for macOS Dictionary.app"
  homepage "https://github.com/jurassicteddy/dict-cli"
  url "https://github.com/jurassicteddy/dict-cli.git",
      revision: "cb341cfb5c97015587ba73d2eef72e7b9fb0bc18"
  version "0.1.0"
  license "MIT"
  head "https://github.com/jurassicteddy/dict-cli.git", branch: "main"

  depends_on xcode: ["15.0", :build]
  depends_on macos: :ventura

  conflicts_with "dict", because: "both install a `dict` binary"

  def install
    system "swift", "build", "--disable-sandbox", "--configuration", "release"
    bin.install ".build/release/dict"
  end

  test do
    assert_match "dict #{version}", shell_output("#{bin}/dict --version")
    assert_match "usage: dict", shell_output("#{bin}/dict --help")
  end
end
