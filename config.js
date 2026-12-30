// ════════════════════════════════════════════════════════════════════
//  CONFIGURAÇÃO DA EMPRESA (TENANT)  —  Fluxa App
// ────────────────────────────────────────────────────────────────────
//  Este é o ÚNICO arquivo que muda entre empresas. O index.html é
//  compartilhado e idêntico em todas — corrigiu um bug, todas recebem.
//
//  PARA CRIAR UMA EMPRESA NOVA:
//   1. Crie um projeto no Supabase (grátis) e rode o setup.sql nele.
//   2. Copie este arquivo e troque os 5 valores marcados com << >> abaixo.
//   3. Faça o deploy num endereço próprio (ver NOVA-EMPRESA.md).
//
//  Obs.: a anon key do Supabase é pública por natureza (vai no navegador).
//  NUNCA coloque aqui a service_role key nem o PAT (sbp_...).
// ════════════════════════════════════════════════════════════════════
window.FLUXA_CONFIG = {
  // << Nome do sistema / empresa (aparece no título da aba) >>
  appName: 'Forthemp',

  // << Credenciais do Supabase desta empresa (Project URL + anon public key) >>
  supabaseUrl: 'https://lswhwcdqeiublbxqjvpq.supabase.co',
  supabaseKey: 'sb_publishable_dgeO5_tOFNLCQCzqqToSEw_wAnmCMEX',

  // << Partes do sistema que a empresa não usa (definido pela Elis em 30/12/2026).
  //    Somem da tela, mas o código continua aqui. Para religar, apague da lista.
  //    Opções: balcao, despesas, piscinas, fornecedores, ordens-compra, nota-fiscal >>
  recursosOcultos: ['balcao','despesas','piscinas','fornecedores','ordens-compra','nota-fiscal'],

  // Empresas separadas: ninguém acessa (este sistema é só da Forthemp)
  acessoGrupo: { aquamotor: ['-'] },

  // << Loja/unidade padrão (id usado como fallback) >>
  lojaPadrao: 'fortemp-itapema',

  // << Rótulo da opção "ver todas" no seletor do cabeçalho >>
  todasLabel: 'Forthemp',

  // << Lojas/unidades que o gestor principal vê juntas em "Todas" >>
  grupoPrincipal: ['fortemp-itapema'],

  // << Lojas/unidades desta empresa.
  //    cor: loja-0 (laranja) | loja-1 (azul) | loja-2 (verde)
  //    grupo: agrupa unidades que compartilham (matriz/filial); use o mesmo
  //           valor para unidades irmãs, ou um valor único se for independente >>
  lojas: [
    { id:'fortemp-itapema',  nome:'Forthemp', cor:'loja-1', grupo:'forthemp', tecs:['Eldecir','Bruno'] }
  ]
};
