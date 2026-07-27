import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'
import { compression } from 'vite-plugin-compression2'

// https://vite.dev/config/
export default defineConfig({
  plugins: [
    react(),
    // Gera arquivos .gz (Gzip) para todos os assets buildados
    compression({ algorithm: 'gzip', exclude: [/\.(png|jpg|jpeg|webp|gif|svg|ico)$/] }),
    // Gera arquivos .br (Brotli) — compressão ainda melhor, suportada pela Netlify
    compression({ algorithm: 'brotliCompress', exclude: [/\.(png|jpg|jpeg|webp|gif|svg|ico)$/] }),
  ],
  build: {
    minify: 'terser',
    terserOptions: {
      compress: {
        drop_console: true,
        drop_debugger: true,
        // Remoções adicionais para diminuir o bundle
        pure_funcs: ['console.log', 'console.info', 'console.warn'],
      },
    },
    rollupOptions: {
      output: {
        manualChunks(id) {
          if (id.includes('node_modules')) {
            // Separar React + React DOM (muda pouco, fica em cache)
            if (id.includes('react-dom') || id.includes('react/')) {
              return 'react-vendor';
            }
            // Swiper sozinho — é grande e raramente muda
            if (id.includes('swiper')) {
              return 'swiper-vendor';
            }
            // Lucide icons separado (grande)
            if (id.includes('lucide')) {
              return 'icons-vendor';
            }
            // Demais dependências
            return 'dependencies';
          }
        },
      },
    },
    // Avisa se algum chunk ultrapassar 500KB
    chunkSizeWarningLimit: 500,
  },
  server: {
    host: true, // Expõe para toda a rede (celulares, tablets, outros PCs)
    port: 5173,
    proxy: {
      '/api': 'http://127.0.0.1:3002',
      '/calculate_shipping': 'http://127.0.0.1:3002',
      '/create_preference': 'http://127.0.0.1:3002',
      '/process_payment': 'http://127.0.0.1:3002',
      // /uploads NÃO é proxy — imagens servidas direto de public/uploads pelo Vite
    }
  }
})
