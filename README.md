# NEONX STORE

Loja estática para GitHub Pages com Supabase Auth, Database e Storage.

## Configuração

1. Crie um projeto em https://supabase.com/dashboard.
2. Em Project Settings → API, copie a Project URL e a chave anon/public.
3. No index.html, substitua COLE_AQUI_A_URL_DO_PROJETO e COLE_AQUI_A_CHAVE_ANON_PUBLIC.
4. No Supabase, abra SQL Editor → New query, copie o conteúdo de supabase-schema.sql e execute.
5. Em Authentication → Providers → Email, habilite Email.
6. Em Authentication → URL Configuration, adicione a URL do GitHub Pages em Site URL e Redirect URLs.
7. Crie uma conta com o e-mail administrador welintondavi234@gmail.com e confirme o e-mail.
8. No GitHub, abra Settings → Pages, selecione Deploy from a branch, branch main e pasta / (root).

## Recursos

- Cadastro, login e logout via Supabase Auth.
- Catálogo compartilhado com pesquisa e filtros.
- Painel administrativo.
- Permissões de produtos e imagens protegidas por Row Level Security e Storage Policies.
- Upload de imagens pelo administrador.
- Carrinho e pedidos vinculados ao usuário.
- Histórico de pedidos do cliente e lista administrativa.

## Segurança e limites

- A chave anon/public é destinada ao frontend. Nunca publique service_role, senha do banco ou chaves secretas.
- As políticas SQL validam o e-mail autenticado no servidor.
- Os pedidos registram intenção de compra; não cobram nem confirmam pagamentos.
- Para vender, integre um provedor de pagamento com backend/webhook e validação de preços/estoque no servidor.
- Não comercialize contas ou itens digitais em desacordo com as regras das plataformas. A loja é independente e não afiliada à Roblox.
