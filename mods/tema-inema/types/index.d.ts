export type NomeDeCor = 'ambar' | 'amarelo' | 'ciano' | 'magenta' | 'verde' | 'azul'

declare module 'claude-code' {
  interface PluginState {
    'tema-ARCKHÉ': { ligado: boolean; projeto: string; hora: string }
  }
}
