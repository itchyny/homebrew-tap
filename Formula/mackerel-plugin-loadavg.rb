class MackerelPluginLoadavg < Formula
  homepage 'https://github.com/itchyny/mackerel-plugin-loadavg'
  version '0.2.2'

  if OS.mac?
    if Hardware::CPU.arm?
      url 'https://github.com/itchyny/mackerel-plugin-loadavg/releases/download/v0.2.2/mackerel-plugin-loadavg-v0.2.2-aarch64-apple-darwin.zip'
      sha256 'cc616af9e180a40699d90918840e04fb7ae45c3da8db9805ab9d1400f77278ce'
    elsif Hardware::CPU.intel?
      url 'https://github.com/itchyny/mackerel-plugin-loadavg/releases/download/v0.2.2/mackerel-plugin-loadavg-v0.2.2-x86_64-apple-darwin.zip'
      sha256 '850a73e254c7fb4ed75e644bc13e04cc8278e75f40cffc92d4eda3a76d729ab2'
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url 'https://github.com/itchyny/mackerel-plugin-loadavg/releases/download/v0.2.2/mackerel-plugin-loadavg-v0.2.2-aarch64-unknown-linux-musl.zip'
      sha256 '01a87889b8c0575df2694c2e564dcf0ca03a3014a1a90f38f9e1703b121129c9'
    elsif Hardware::CPU.intel?
      url 'https://github.com/itchyny/mackerel-plugin-loadavg/releases/download/v0.2.2/mackerel-plugin-loadavg-v0.2.2-x86_64-unknown-linux-musl.zip'
      sha256 'd48bc7e33ddb1dcb241a168d4ddc35692608edb9450e175ca210908921ca91df'
    end
  end

  head do
    url 'https://github.com/itchyny/mackerel-plugin-loadavg.git'
    depends_on 'rust' => :build
  end

  def install
    if build.head?
      system 'cargo', 'install', *std_cargo_args
    else
      bin.install 'mackerel-plugin-loadavg'
    end
  end

  test do
    system "#{bin}/mackerel-plugin-loadavg"
  end
end
