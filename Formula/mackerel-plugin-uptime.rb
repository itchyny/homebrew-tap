class MackerelPluginUptime < Formula
  homepage 'https://github.com/itchyny/mackerel-plugin-uptime'
  version '0.2.3'

  if OS.mac?
    if Hardware::CPU.arm?
      url 'https://github.com/itchyny/mackerel-plugin-uptime/releases/download/v0.2.3/mackerel-plugin-uptime-v0.2.3-aarch64-apple-darwin.zip'
      sha256 'f1855f131cd079c84858dd3d022c3cc185df351cfe38fa869f09d49e9d8a259a'
    elsif Hardware::CPU.intel?
      url 'https://github.com/itchyny/mackerel-plugin-uptime/releases/download/v0.2.3/mackerel-plugin-uptime-v0.2.3-x86_64-apple-darwin.zip'
      sha256 '7ebce20f7a1ec61732e9b49d6ae17834464004474c39a4b53339931d6a5401f0'
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url 'https://github.com/itchyny/mackerel-plugin-uptime/releases/download/v0.2.3/mackerel-plugin-uptime-v0.2.3-aarch64-unknown-linux-musl.zip'
      sha256 '395b7dc5ffb5879745985ced03e44937e233567e7fa17b356fdbc213cee534d9'
    elsif Hardware::CPU.intel?
      url 'https://github.com/itchyny/mackerel-plugin-uptime/releases/download/v0.2.3/mackerel-plugin-uptime-v0.2.3-x86_64-unknown-linux-musl.zip'
      sha256 '8aff6567507b78f633cbd240eeeda1662031638bd346f2ba885e753509eb9f50'
    end
  end

  head do
    url 'https://github.com/itchyny/mackerel-plugin-uptime.git'
    depends_on 'rust' => :build
  end

  def install
    if build.head?
      system 'cargo', 'install', *std_cargo_args
    else
      bin.install 'mackerel-plugin-uptime'
    end
  end

  test do
    system "#{bin}/mackerel-plugin-uptime"
  end
end
