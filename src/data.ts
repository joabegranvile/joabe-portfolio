export const services = [
  {
    title: 'IA e agentes',
    pain: 'Sua equipe perde horas com tarefas repetitivas ou a informação da empresa está espalhada.',
    deliver: [
      'Agentes que executam tarefas: atendimento, triagem, automação de processos',
      'Chat que responde com os documentos da empresa (RAG)',
      'Servidores MCP ligando a IA aos seus sistemas',
      'Integração com OpenAI, Claude e Gemini, com controle de custo',
    ],
  },
  {
    title: 'APIs e integrações',
    pain: 'Sistemas que não conversam, processos manuais entre ERP, pagamento e planilha.',
    deliver: [
      'APIs em NestJS e Go, documentadas e testadas',
      'Integração com ERP, PIX, boleto, nota fiscal e WhatsApp',
      'Importação de planilhas e sincronização de dados',
    ],
  },
  {
    title: 'Cloud e DevOps',
    pain: 'Deploy na mão, sistema lento ou fora do ar sem ninguém saber por quê.',
    deliver: [
      'Infraestrutura em GCP com Terraform e Kubernetes',
      'CI/CD: cada push testado e publicado automaticamente',
      'Monitoramento, cache e filas para aguentar carga',
    ],
  },
  {
    title: 'MVP completo',
    pain: 'Você tem a ideia e precisa do produto rodando, sem montar um time inteiro.',
    deliver: [
      'Backend, banco e app (Flutter: Android, iOS e web)',
      'Login, permissões, notificações e relatórios',
      'Publicado e pronto para os primeiros clientes',
    ],
  },
];

export const alsoServices = ['Consultoria de arquitetura', 'Revisão de código', 'Sustentação mensal'];

export const steps = [
  { title: 'Conversa', text: 'Entendo o problema e o resultado que você espera. Sem custo.' },
  { title: 'Proposta', text: 'Escopo, prazo e valor fechados por escrito.' },
  { title: 'Entregas curtas', text: 'Você vê o sistema funcionando a cada semana, não só no fim.' },
  { title: 'Suporte', text: 'Acompanho a produção depois da entrega.' },
];

export const stack = [
  'TypeScript', 'NestJS', 'Go', 'PostgreSQL', 'Redis', 'Firestore',
  'GCP', 'Kubernetes', 'Terraform', 'Docker', 'GitHub Actions', 'Datadog',
  'Flutter', 'OpenAI', 'Claude', 'Gemini', 'MCP',
];
