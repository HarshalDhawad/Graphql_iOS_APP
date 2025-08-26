import SwiftUI
import RocketReserverAPI
import SDWebImageSwiftUI

struct LaunchRow: View {
    private let placeholderImg = Image("placeholder")
    let launch: LaunchListQuery.Data.Launches.Launch
    var body: some View {
        HStack {
            if let missionPatch = launch.mission?.missionPatch {
                WebImage(url: URL(string: missionPatch))
                    .resizable()
                    .placeholder(placeholderImg)
                    .indicator(.activity)
                    .scaledToFit()
                    .frame(width: 50, height: 50)
            } else {
                placeholderImg
                    .resizable()
                    .scaledToFit()
                    .frame(width: 50, height: 50)
            }
            
            VStack(alignment: .leading) {
                Text(launch.mission?.name ?? "Mission Name")
                Text(launch.site ?? "Launch Site")
                    .font(.system(size: 14))
            }
            Spacer()
        }
        .padding(4)
    }
}
