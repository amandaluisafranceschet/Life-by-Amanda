# Life by Amanda — versão inicial (MVP)
Minha vida, meu ritmo. Aplicativo web responsivo com identidade rosé, cards pastel e formulários em português. Não contém registros pessoais reais nem credenciais. Os nomes dos módulos e a marca serão visíveis a quem acessar o código/site.

## 1. Publicar o protótipo no GitHub Pages
1. Acesse https://github.com/new e crie um repositório `life-by-amanda`. Verifique se seu plano permite GitHub Pages em repositórios privados; um site Pages pode ser público mesmo quando o repositório é privado. Se não quiser divulgar a marca e os nomes dos módulos, não publique publicamente.
2. Descompacte o ZIP. No repositório, use **Add file > Upload files**. Envie os arquivos que estão dentro da pasta, e não a pasta inteira nem o ZIP. O `index.html` deve estar na raiz. Confirme com **Commit changes**.
3. Abra **Settings > Pages > Build and deployment > Source > Deploy from a branch**. Selecione `main` e `/(root)`, depois **Save**.
4. Quando a publicação estiver concluída, abra o endereço indicado em Settings > Pages. Geralmente é `https://SEU-USUARIO.github.io/life-by-amanda/`.
5. O app sem configuração de Supabase é apenas uma demonstração local. NÃO insira dados reais de saúde ou finanças nesse modo. Os registros fictícios são gravados apenas no navegador e NÃO migram automaticamente para a nuvem.

## 2. Configurar login e banco de dados antes do uso real
1. Acesse https://supabase.com/dashboard e crie um projeto seu. Guarde a senha do banco em local seguro.
2. No projeto, abra **SQL Editor > New query**. Cole o conteúdo de `supabase.sql` e execute. A tabela life_records usa RLS com políticas de acesso por usuário autenticado.
3. Em **Connect** ou nas configurações de API do projeto, copie a Project URL e a chave **publishable** (ou anon legada). NUNCA coloque a chave secret, service_role, senha do banco ou dados pessoais em arquivos do GitHub.
4. Edite `config.js` no GitHub:
   ```js
   window.LIFE_CONFIG = {
     url: "https://SEU-PROJETO.supabase.co",
     publishableKey: "SUA-CHAVE-PUBLICAVEL"
   };
   ```
5. No Supabase, em **Authentication > URL Configuration**, informe o endereço HTTPS exato do site como Site URL e inclua-o nas Redirect URLs. Mantenha confirmação de e-mail habilitada. Confirme que login por e-mail está habilitado.
6. Faça commit do config.js e aguarde o deploy do GitHub Pages. A tela passa a exigir login. Crie sua conta, confirme pelo e-mail e entre. Use a mesma conta em todos os dispositivos. Depois da criação da conta, se o aplicativo for apenas pessoal, desabilite novos cadastros nas configurações de Authentication (sem desabilitar login por e-mail).
7. Antes de inserir dados reais: teste com dados fictícios, faça login com a mesma conta em dois dispositivos, crie/edite/exclua um registro e atualize a segunda tela (botão ↻). Teste com outra conta de teste que não deve enxergar registros da primeira. Não prossiga se qualquer teste falhar. Revise as políticas RLS no painel. Não envie backups ao GitHub.

## 3. Usar no iPhone/iPad
Abra a URL publicada pelo Safari > Compartilhar > Adicionar à Tela de Início. O manifesto permite apresentação como web app conforme o navegador. Não é um app nativo da App Store e não oferece funcionamento offline completo. No computador, abra o mesmo link.

## 4. O que foi implementado nesta versão
- Dashboard em rosé, cards pastel, menu, navegação e registro rápido.
- 19 áreas principais e saúde feminina como subárea (também com atalho direto): rotina, hidratação, biblioteca/leitura, treino, autocuidado, medicamentos, sono, Mounjaro, peso/medidas, finanças, diário, agenda, metas, evolução, saúde, alimentação, hábitos, enxaqueca e configurações.
- Cadastro, edição e exclusão de registros, histórico, contador de água, progresso de leitura, cálculo estimado de hora de dormir e IMC, estatísticas básicas do mês, registros de crise ao despertar, TPM e escapes, referência de prazo do DIU, checklist de hábitos/medicações/agenda, recorrências simples, cinco modos configuráveis, exportação JSON e impressão do relatório via navegador.
- Login Supabase com email/senha e RLS, leitura ao abrir/retomar a janela/atualizar e escrita no servidor. Não há sincronização em tempo real nem fila de alterações offline. Alterações concorrentes no mesmo registro podem sobrescrever uma à outra.
- A próxima data do Mounjaro é definida pelo usuário conforme prescrição, sem ajuste automático de dose ou calendário. O módulo de saúde feminina não prevê ovulação ou menstruação. Os campos de saúde são informativos, não substituem acompanhamento clínico.

## 5. Limites e próximas etapas
Esta é uma primeira implementação funcional planejada, não uma entrega final de todas as funcionalidades avançadas. Não inclui notificações push, alarmes nativos, cronômetros, GPS, Apple Saúde/Watch, Face ID, anexos/fotos, biblioteca de capas, gráficos completos e calendário visual avançado, correlações automáticas de enxaqueca, questionários clínicos, backup automático/restauração, estoque automático de medicamentos, nem integração financeira automática. Os registros podem ser exportados; restauração automática não existe. A data de manutenção do autocuidado é uma recorrência básica. A segurança, confirmação de e-mail, isolamento entre contas e sincronização real precisam ser verificados no projeto Supabase configurado antes do uso real. As metas e horários iniciais são exemplos editáveis, não recomendações clínicas. O aplicativo não promete conformidade regulatória ou criptografia ponta a ponta. Não armazene senhas ou documentos sensíveis em notas.

## Arquivos
- `index.html` — página principal
- `style.css` — identidade visual e layout responsivo
- `app.js` — formulários, registros e lógica
- `config.js` — configuração pública do Supabase
- `supabase.sql` — tabela e políticas RLS
- `manifest.webmanifest`, `icon.svg`, `.nojekyll` — identidade e publicação web

## Referências de configuração
- https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site
- https://supabase.com/docs/reference/javascript/installing
- https://supabase.com/docs/guides/database/postgres/row-level-security
- https://supabase.com/docs/guides/auth/passwords
