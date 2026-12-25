cask "routeconverter" do
  arch arm: "aarch64", intel: "x64"

  version "3.8"
  sha256 arm:   "84ebc46d9053637f5cf8c731c9f6bc7e1680540ee754f64078e79e9c976278de",
         intel: "2ed35272cd7e589c561a614a334aaef1d40c27dea03bd87bbbabc55a9c1c84bc"

  url "https://releases.routeconverter.com/previous-releases/#{version}/RouteConverterMac-#{arch}.app.zip"
  name "RouteConverter"
  desc "Convert, edit and visualize GPS routes, tracks and waypoints"
  homepage "https://www.routeconverter.com/"

  livecheck do
    url "https://github.com/cpesch/RouteConverter/releases/latest"
    strategy :github_latest
  end

  auto_updates false
  depends_on macos: :big_sur

  app "RouteConverter.app"

  caveats do
    <<~EOS
      RouteConverter.app is not notarized by Apple, so Gatekeeper blocks the
      first launch. Open the app once, then go to System Settings > Privacy &
      Security and choose Open Anyway, or run:
        xattr -dr com.apple.quarantine "#{appdir}/RouteConverter.app"
    EOS
  end
end
