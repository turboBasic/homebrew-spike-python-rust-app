class SpikePythonRustApp < Formula
  desc "Typer CLI with a bundled Rust helper"
  homepage "https://github.com/turboBasic/spike-python-rust-app"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/turboBasic/spike-python-rust-app/releases/download/v0.1.0/spike-python-rust-app-aarch64-apple-darwin.tar.gz"
      sha256 "a7f2870d4fd903547cb35c070f7bda5a7c70ab46aa12189f873315cdb2bf1107"
    end
  end

  preserve_rpath

  def install
    prefix.install Dir["*"]
  end

  test do
    system bin/"spike-python-rust-app", "--out", testpath
    assert_predicate testpath/"plot.png", :file?
  end
end
