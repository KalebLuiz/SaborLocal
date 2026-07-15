# Sabor Local 

> **Projeto de Avaliação Final** desenvolvido no 1º semestre do curso de **Sistemas de Informação**.
> Um ecossistema completo de Delivery focado no comércio local, composto por um aplicativo mobile para o cliente e um painel web administrativo para a gestão de pedidos e controle operacional.

---



---

## Visão Geral do Projeto

O **Sabor Local** nasceu do desafio de integrar uma experiência fluida e segura para o usuário final (Mobile). 

O projeto simula um fluxo de ponta a ponta realista de um aplicativo de delivery, cobrindo desde a autenticação com fatores de segurança adicionais até o processamento de pagamentos e acompanhamento de status de pedidos em tempo real.

---

## Tecnologias e Arquitetura

O sistema foi arquitetado para ser escalável, seguro e responsivo:

*   **Front-end Mobile:** Desenvolvido com foco em UX/UI limpa, oferecendo transições suaves e validações em tempo real.
*   **Segurança e Backend:**
    *   **Autenticação Avançada:** Sistema de login com validações de dados rigorosas (verificação de CPF).
    *   **Autenticação de Dois Fatores (2FA/OTP):** Envio de código de uso único e temporário via e-mail para validação de novas contas.
    *   **Integração de APIs & Serviços:** Integração com APIs de busca de CEP para preenchimento automático de endereço e simulação de banco de dados/AWS.

---

## Principais Funcionalidades

### Aplicativo Mobile (Cliente)
1.  **Fluxo de Onboarding & Cadastro Seguro:**
    *   Validação em tempo real de campos (como formato do CPF e requisitos de força de senha com no mínimo 8 dígitos).
    *   **Segurança OTP:** Confirmação de cadastro via token de uso único enviado por e-mail, mitigando a criação de contas fakes.
2.  **Geolocalização simplificada:** Integração de busca automática de logradouro e bairro via CEP.
3.  **Cardápio Dinâmico:** Separado por categorias (Destaques, Pratos e Bebidas) exibindo preços, fotos e descrições detalhadas.
4.  **Carrinho de Compras Interativo:** Adição rápida de itens diretamente do catálogo, remoção instantânea e atualização de valores em tempo real.
5.  **Carteira Digital & Checkout:** Cadastro e gerenciamento de cartões de crédito integrados de forma segura para realização da compra.
6.  **Acompanhamento de Pedidos:** Tela dedicada "Meus Pedidos" com atualização dinâmica do status do pedido (Em andamento).
7.  **Área do Cliente:** Edição de dados pessoais, gestão de múltiplos endereços e cartões salvos.
8.  **Central de Ajuda:** FAQ interativo e botão de redirecionamento direto para atendimento via **Chatbot no Telegram**.

### Painel Administrativo Web (Gestão)
*   **Autenticação do Administrador:** Login seguro reservado a gerentes e operadores.
*   **Manter Papéis & Permissões:** Controle de acessos baseado em perfis (RBAC).
*   **Manter Colaboradores:** Gestão de usuários internos (cadastro, edição, remoção).
*   **Manter Produtos:** Cadastro e controle do estoque do cardápio digital (preços, descrições, categorias).

---

## Aprendizados 
Sendo o projeto de avaliação do nosso primeiro semestre em Sistemas de Informação, superamos desafios significativos:
*   Implementação prática de arquitetura baseada em segurança de ponta a ponta (OTP e validações complexas de inputs).
*   Consumo eficiente de APIs externas (Busca de CEP, mensageria e controle de estados).
