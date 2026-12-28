cask "meshhop" do
  version "1.0.2"
  sha256 "57ed9353ff8a655dbd90ef0c0371dfcac3dbcb2063d2bf5777a0c0b7ebf69355"

  url "https://meshhop.app/download/MeshHop-#{version}.dmg"
  name "MeshHop"
  desc "Messenger for MeshCore radios"
  homepage "https://meshhop.app/"

  livecheck do
    url "https://meshhop.app/download/"
    regex(/href=.*?MeshHop[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on macos: :tahoe

  app "MeshHop.app"

  zap trash: "~/Library/Containers/com.iapns.meshscope"
end
