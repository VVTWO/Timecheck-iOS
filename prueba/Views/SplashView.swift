import SwiftUI

struct SplashView: View {
    @State private var isActive = false

    var body: some View {
        if isActive {
            MainTabView()
        } else {
            ZStack {
                AppTheme.purplePrimary.ignoresSafeArea()

                VStack(spacing: 24) {
                    Image(systemName: "clock.fill")
                        .resizable()
                        .frame(width: 120, height: 120)
                        .foregroundColor(.white)

                    Text("TimeTracker")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.white)

                    Text("Control de Asistencia Corporativo")
                        .font(.system(size: 16))
                        .foregroundColor(.white.opacity(0.8))

                    ProgressView()
                        .tint(.white)
                        .padding(.top, 40)
                }
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                    withAnimation { isActive = true }
                }
            }
        }
    }
}
