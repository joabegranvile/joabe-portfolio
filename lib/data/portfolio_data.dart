import '../models/project.dart';

const projects = [
  Project(
    name: 'Microsservices Template',
    description:
        'Template de arquitetura de microsserviços com foco em sistemas distribuídos, seguindo Clean Architecture e DDD.',
    tags: ['Node.js', 'NestJS', 'DDD', 'Clean Architecture'],
    githubUrl: 'https://github.com/joabegranvile/microsservices-template',
  ),
  Project(
    name: 'Nest GraphQL',
    description:
        'API GraphQL construída com NestJS, demonstrando boas práticas de backend com TypeScript.',
    tags: ['NestJS', 'GraphQL', 'TypeScript'],
    githubUrl: 'https://github.com/joabegranvile/Nest_GraphQL',
  ),
  Project(
    name: 'Auth Login NestJS',
    description:
        'API de autenticação e login com NestJS, incluindo fluxos de segurança e tratamento de sessão.',
    tags: ['NestJS', 'Auth', 'JWT'],
    githubUrl: 'https://github.com/joabegranvile/Auth-Login-NestJs',
  ),
  Project(
    name: 'Encurtador de URL',
    description:
        'Serviço de encurtamento de URLs com armazenamento e redirecionamento, construído para estudo de backend.',
    tags: ['Node.js', 'Redis', 'API'],
    githubUrl: 'https://github.com/joabegranvile/encurtador-url',
  ),
  Project(
    name: 'Exemplo Async Redis',
    description:
        'Exemplo de uso de Redis assíncrono em aplicações Node.js, cobrindo filas e cache distribuído.',
    tags: ['Redis', 'Node.js', 'Async'],
    githubUrl: 'https://github.com/joabegranvile/example-async-redis',
  ),
  Project(
    name: 'Terraform Study',
    description:
        'Estudos de Infrastructure as Code com Terraform, cobrindo providers, state e ciclo de vida de recursos.',
    tags: ['Terraform', 'IaC', 'GCP'],
    githubUrl: 'https://github.com/joabegranvile/terraform-study',
  ),
  Project(
    name: 'HTTP from TCP',
    description:
        'Implementação de um servidor HTTP do zero sobre TCP, em Go — exercício de redes e protocolos.',
    tags: ['Go', 'HTTP', 'TCP'],
    githubUrl: 'https://github.com/joabegranvile/httpfromtcp',
  ),
  Project(
    name: 'Learn Go',
    description:
        'Jornada de aprendizado em Go, com exemplos práticos de programação e estruturas da linguagem.',
    tags: ['Go', 'Aprendizado'],
    githubUrl: 'https://github.com/joabegranvile/learn-go',
  ),
];

const skills = [
  'TypeScript',
  'Node.js',
  'NestJS',
  'PostgreSQL',
  'Redis',
  'Docker',
  'Kubernetes',
  'GCP / GKE',
  'Terraform',
  'Datadog',
  'GitHub Actions',
  'MobX',
  'Flutter',
  'Go',
];
