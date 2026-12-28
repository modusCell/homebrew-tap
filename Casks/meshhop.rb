cask "meshhop" do
  version "1.0.1"
  sha256 "b228deba34d0adf49638316aa78d6a6a92e75824d39b873c8e1e7c99956cd241"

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
