import SwiftUI
import CoreImage.CIFilterBuiltins

struct QRCardView: View {
    @Environment(\.dismiss) private var dismiss

    let name = "MARLEN"
    let lastName = "Miranda Landa"
    let position = "Psicólogo Organizacional"
    let empId = "1151396"
    let validUntil = "17/09/2025"

    @State private var appeared = false

    var body: some View {
        ZStack {
            // Fondo con blur oscuro
            Color.black.opacity(0.7)
                .ignoresSafeArea()
                .onTapGesture { dismiss() }

            // Tarjeta
            ZStack(alignment: .top) {
                cardBody
                    .offset(y: 55)

                avatarHeader
            }
            .padding(.horizontal, 24)
            .scaleEffect(appeared ? 1 : 0.88)
            .opacity(appeared ? 1 : 0)
        }
        .onAppear {
            withAnimation(.spring(response: 0.35, dampingFraction: 0.72)) {
                appeared = true
            }
        }
    }

    // MARK: - Avatar superpuesto
    private var avatarHeader: some View {
        ZStack {
            // Anillo exterior gradiente
            Circle()
                .stroke(
                    LinearGradient(
                        colors: [AppTheme.purpleLight, AppTheme.purpleDark],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 3
                )
                .frame(width: 116, height: 116)

            // Fondo blanco
            Circle()
                .fill(.white)
                .frame(width: 108, height: 108)
                .shadow(color: AppTheme.purplePrimary.opacity(0.25), radius: 12, y: 4)

            // Foto / ícono
            Image("cara")
                .resizable()
                .scaledToFill()
                .frame(width: 100, height: 100)
                .clipShape(Circle())
        }
        .zIndex(1)
    }

    // MARK: - Cuerpo de la tarjeta
    private var cardBody: some View {
        VStack(spacing: 0) {
            // Header morado con nombre
            ZStack {
                LinearGradient(
                    colors: [AppTheme.purpleDark, AppTheme.purplePrimary],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .clipShape(
                    RoundedCornerShape(radius: 24, corners: [.topLeft, .topRight])
                )

                VStack(spacing: 4) {
                    Spacer().frame(height: 64)

                    Text(name)
                        .font(.system(size: 32, weight: .bold))
                        .tracking(2)
                        .foregroundColor(.white)

                    Text(lastName)
                        .font(.system(size: 16))
                        .foregroundColor(.white.opacity(0.85))

                    // Badge de puesto
                    Text(position)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(AppTheme.purplePrimary)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 5)
                        .background(Capsule().fill(.white))
                        .padding(.top, 8)
                        .padding(.bottom, 20)
                }
            }
            .frame(height: 220)

            // Cuerpo blanco
            VStack(spacing: 20) {
                // Marco del QR
                VStack(spacing: 12) {
                    if let qrImage = generateQR() {
                        ZStack {
                            // Marco decorativo
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(AppTheme.purpleBorder, lineWidth: 1.5)
                                .background(
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(AppTheme.purpleSurface.opacity(0.4))
                                )

                            Image(uiImage: qrImage)
                                .interpolation(.none)
                                .resizable()
                                .scaledToFit()
                                .padding(16)
                        }
                        .frame(maxWidth: .infinity)
                        .aspectRatio(1, contentMode: .fit)
                        .padding(.horizontal, 8)
                    }

                    Text("Escanea para verificar identidad")
                        .font(.system(size: 11))
                        .foregroundColor(AppTheme.textSecondary)
                }

                // Chips de info
                HStack(spacing: 10) {
                    infoChip(icon: "person.text.rectangle.fill", value: "ID: \(empId)", color: AppTheme.purplePrimary)
                    infoChip(icon: "calendar.badge.checkmark", value: validUntil, color: Color(hex: "#4CAF50"))
                }

                // Botón cerrar
                Button { dismiss() } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "xmark")
                            .font(.system(size: 13, weight: .bold))
                        Text("Cerrar")
                            .font(.system(size: 14, weight: .semibold))
                    }
                    .foregroundColor(AppTheme.textSecondary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(hex: "#F0EBF8"))
                    )
                }
                .padding(.bottom, 4)
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .padding(.bottom, 24)
            .background(
                RoundedCornerShape(radius: 24, corners: [.bottomLeft, .bottomRight])
                    .fill(.white)
            )
        }
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .shadow(color: .black.opacity(0.3), radius: 24, y: 12)
    }

    private func infoChip(icon: String, value: String, color: Color) -> some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 13))
                .foregroundColor(color)
            Text(value)
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(AppTheme.textPrimary)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(color.opacity(0.08))
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(color.opacity(0.2), lineWidth: 1)
                )
        )
    }

    // MARK: - QR Generator
    private func generateQR() -> UIImage? {
        let payload = "ID:\(empId)|NOMBRE:\(name) \(lastName)|PUESTO:\(position)|VIGENCIA:\(validUntil)"
        let context = CIContext()
        let filter = CIFilter.qrCodeGenerator()
        filter.message = Data(payload.utf8)
        filter.correctionLevel = "M"
        guard let output = filter.outputImage else { return nil }
        let scale = 900.0 / output.extent.width
        let scaled = output.transformed(by: CGAffineTransform(scaleX: scale, y: scale))
        guard let cgImage = context.createCGImage(scaled, from: scaled.extent) else { return nil }
        return UIImage(cgImage: cgImage)
    }
}

// MARK: - Shape helper para esquinas selectivas
struct RoundedCornerShape: Shape {
    let radius: CGFloat
    let corners: UIRectCorner

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}
