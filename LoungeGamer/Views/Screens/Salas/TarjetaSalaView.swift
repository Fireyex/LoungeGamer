import SwiftUI

struct TarjetaSalaView: View {
    let titulo: String
    let precio: String
    let etiqueta: String
    let colorFondo: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Título de la sala
            Text(titulo)
                .font(AppTypography.title2)
                .bold()
                .foregroundColor(.black)
                .lineLimit(2)
            
            Spacer()
            
            // Precio destacado
            Text(precio)
                .font(AppTypography.body)
                .bold()
                .foregroundColor(.black)
            
            // Etiqueta inferior
            Text(etiqueta)
                .font(.caption)
                .bold()
                .padding(.horizontal, 10)
                .padding(.vertical, 4)
                .background(Color.black.opacity(0.15))
                .foregroundColor(.black)
        }
        .padding(18)
        .frame(width: 250, height: 180)
        .background(colorFondo)
        .cornerRadius(16)
    }
}
