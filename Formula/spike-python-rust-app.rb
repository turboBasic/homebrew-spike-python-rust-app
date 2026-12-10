class SpikePythonRustApp < Formula
  include Language::Python::Virtualenv

  desc "Typer CLI with a bundled Rust helper"
  homepage "https://github.com/turboBasic/spike-python-rust-app"
  license "MIT"

  depends_on "python-matplotlib"
  depends_on "python@3.15"

  on_macos do
    on_arm do
      url "https://github.com/turboBasic/spike-python-rust-app/releases/download/v0.1.1/spike-python-rust-app-aarch64-apple-darwin.tar.gz"
      sha256 "04032ffedf45cc166321694c78f3ba7b2814bd673c21328ddb66894f7ed2c21e"
    end
  end

  resource "click" do
    url "https://files.pythonhosted.org/packages/31/7d/164b7ffc8624fe9efb4221bf9af485d5c1e41b9ae118045d2b6dc5457d8b/click-8.5.1-py3-none-any.whl"
    sha256 "8bb5376d2006950386f8c6427613334a2acadc5f559cb80e638d00b4df957e37"
  end

  resource "markdown-it-py" do
    url "https://files.pythonhosted.org/packages/c9/31/5f0ac2f1a1c67423c995c731a11cd4ad05d081a2be969d74f868bdb9cc70/markdown_it_py-4.3.0-py3-none-any.whl"
    sha256 "7aa1511a46c39138de78d9eba92ce47e63124d8003fc98b3a351909e04239efa"
  end

  resource "mdurl" do
    url "https://files.pythonhosted.org/packages/b3/38/89ba8ad64ae25be8de66a6d463314cf1eb366222074cfda9ee839c56a4b4/mdurl-0.1.2-py3-none-any.whl"
    sha256 "84008a41e51615a49fc9966191ff91509e3c40b939176e643fd50a5c2196b8f8"
  end

  resource "pygments" do
    url "https://files.pythonhosted.org/packages/71/46/17f022dd3e953bf20a04a028a21ec746d942f8d2af30fa0f124fa0e6a684/pygments-2.21.0-py3-none-any.whl"
    sha256 "2363c69b61c4a97c838da3b130dcd6468f4848992b21a82f2a63ec34377137d9"
  end

  resource "rich" do
    url "https://files.pythonhosted.org/packages/82/3b/64d4899d73f91ba49a8c18a8ff3f0ea8f1c1d75481760df8c68ef5235bf5/rich-15.0.0-py3-none-any.whl"
    sha256 "33bd4ef74232fb73fe9279a257718407f169c09b78a87ad3d296f548e27de0bb"
  end

  resource "shellingham" do
    url "https://files.pythonhosted.org/packages/e0/f9/0595336914c5619e5f28a1fb793285925a8cd4b432c9da0a987836c7f822/shellingham-1.5.4-py2.py3-none-any.whl"
    sha256 "7ecfff8f2fd72616f7481040475a65b2bf8af90a56c89140852d1120324e8686"
  end

  resource "typer" do
    url "https://files.pythonhosted.org/packages/00/22/35617eee79080a5d071d0f14ad698d325ee6b3bf824fc0467c03b30e7fa8/typer-0.19.2-py3-none-any.whl"
    sha256 "755e7e19670ffad8283db353267cb81ef252f595aa6834a0d1ca9312d9326cb9"
  end

  resource "typing-extensions" do
    url "https://files.pythonhosted.org/packages/49/d3/b8441a820a491ddfc024b0b0cf0393375b75ea13866d9c66727e54c2fc80/typing_extensions-4.16.0-py3-none-any.whl"
    sha256 "481caa481374e813c1b176ada14e97f1f67a4539ce9cfeb3f350d78d6370c2e8"
  end

  def install
    app = "libexec/spike-python-rust-app"
    libexec.install "#{app}/spike.py", "#{app}/toml-writer"

    venv = virtualenv_create(libexec/"venv", "python3.15", system_site_packages: true)
    venv.pip_install resources

    (bin/"spike-python-rust-app").write <<~SH
      #!/bin/sh
      exec "#{opt_libexec}/venv/bin/python" "#{opt_libexec}/spike.py" "$@"
    SH
  end

  test do
    output = testpath/"spike smoke"
    system bin/"spike-python-rust-app", "--out", output
    assert_equal <<~TOML, (output/"data.toml").read
      title = "spike"
      x = [1, 2, 3, 4, 5]
      y = [1, 4, 9, 16, 25]
    TOML
    assert_predicate output/"plot.png", :file?
  end
end
