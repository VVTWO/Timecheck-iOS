import SwiftUI

struct CategoriesView: View {
    @StateObject private var viewModel = CategoriesViewModel()

    var body: some View {
        VStack(spacing: 0) {
            headerSection
            filterChips
            ScrollView(showsIndicators: false) {
                categoryGrid
                    .padding(.horizontal, 16)
                    .padding(.vertical, 16)
            }
            .background(Color(hex: "#F8F5FC"))
        }
    }

    // MARK: Header
    private var headerSection: some View {
        ZStack {
            LinearGradient(
                colors: [AppTheme.purpleDark, AppTheme.purplePrimary],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            VStack(spacing: 16) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Categorías")
                            .font(.system(size: 26, weight: .bold))
                            .foregroundColor(.white)
                        Text("\(viewModel.categories.count) módulos disponibles")
                            .font(.system(size: 13))
                            .foregroundColor(.white.opacity(0.75))
                    }
                    Spacer()
                    ZStack {
                        Circle()
                            .fill(.white.opacity(0.15))
                            .frame(width: 44, height: 44)
                        Image(systemName: "square.grid.2x2.fill")
                            .font(.system(size: 18))
                            .foregroundColor(.white)
                    }
                }

                // Buscador
                HStack(spacing: 10) {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(AppTheme.textSecondary)
                    TextField("Buscar categoría...", text: $viewModel.searchText)
                        .font(.system(size: 15))
                }
                .padding(12)
                .background(RoundedRectangle(cornerRadius: 12).fill(.white))
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .padding(.bottom, 20)
        }
    }

    // MARK: Filter chips
    private var filterChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(viewModel.tags, id: \.self) { tag in
                    Button { withAnimation(.spring(response: 0.3)) { viewModel.selectedTag = tag } } label: {
                        Text(tag)
                            .font(.system(size: 13, weight: .medium))
                            .foregroundColor(viewModel.selectedTag == tag ? .white : AppTheme.purplePrimary)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(
                                Capsule()
                                    .fill(viewModel.selectedTag == tag ? AppTheme.purplePrimary : .white)
                                    .shadow(color: .black.opacity(0.06), radius: 4, y: 2)
                            )
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
        }
        .background(Color(hex: "#F8F5FC"))
    }

    // MARK: Grid
    private var categoryGrid: some View {
        LazyVGrid(
            columns: [GridItem(.flexible()), GridItem(.flexible())],
            spacing: 14
        ) {
            ForEach(viewModel.filtered) { cat in
                CategoryCard(category: cat)
            }
        }
    }
}

// MARK: - Category Card
struct CategoryCard: View {
    let category: AppCategory
    @State private var pressed = false

    var body: some View {
        HStack(spacing: 14) {
            // Ícono
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(category.color.opacity(0.12))
                    .frame(width: 52, height: 52)
                Image(systemName: category.icon)
                    .font(.system(size: 22, weight: .medium))
                    .foregroundColor(category.color)
            }

            // Texto
            VStack(alignment: .leading, spacing: 3) {
                Text(category.title)
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(AppTheme.textPrimary)
                    .lineLimit(2)
                Text(category.description)
                    .font(.system(size: 11))
                    .foregroundColor(AppTheme.textSecondary)
                    .lineLimit(1)

                // Tag pill
                Text(category.tag)
                    .font(.system(size: 10, weight: .medium))
                    .foregroundColor(category.color)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(Capsule().fill(category.color.opacity(0.1)))
            }

            Spacer(minLength: 0)
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(.white)
                .shadow(color: .black.opacity(0.05), radius: 8, y: 3)
        )
        .scaleEffect(pressed ? 0.96 : 1.0)
        .onTapGesture {
            withAnimation(.spring(response: 0.2, dampingFraction: 0.6)) { pressed = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                withAnimation(.spring(response: 0.2, dampingFraction: 0.6)) { pressed = false }
            }
        }
    }
}
