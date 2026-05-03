# 🧮 Calculador de Média - IFSP

Este é um aplicativo desenvolvido em **Flutter** para o cálculo de médias estudantis, totalmente personalizado com a identidade visual do **IFSP (Instituto Federal de São Paulo)**. O projeto evoluiu de uma ferramenta simples para um sistema de formulário completo com processamento de dados e feedback visual dinâmico.

---

## 🚀 Funcionalidades Principais

* **Entrada de Dados**: Campos validados para Nome, E-mail e três Notas.
* **Cálculo de Média Dinâmico**: Processamento instantâneo da média aritmética simples.
* **Suporte à Acentuação**: Configuração de teclado e renderização específica para aceitar nomes acentuados (ex: Márcio, André).
* **Feedback Visual de Status**:
    * 🟢 **Verde (`#32A041`)**: Média igual ou superior a **6.0**.
    * 🔴 **Vermelho (`#E40513`)**: Média inferior a **6.0**.
* **Gestão de Estado**: Botão dedicado para limpar todos os campos e resetar a interface.

---

## 🎨 Identidade Visual e UI/UX

O design foi projetado para refletir a paleta de cores institucional do IFSP:

* **AppBar e Botão Calcular**: Verde Institucional IFSP.
* **Botão de Limpeza**: Vermelho Institucional IFSP.
* **Destaque de Resultados**: Uso de `RichText` para aplicar **negrito apenas nos valores**, mantendo os rótulos em peso normal.
* **Iconografia**: 
    * Ícone de calculadora estilizado dentro da aplicação.
    * **App Icon**: Ícone de calculadora personalizado, configurado com suporte a ícones adaptativos do Android.

---

## 🛠️ Tecnologias e Bibliotecas

* **Framework**: [Flutter](https://flutter.dev)
* **Linguagem**: [Dart](https://dart.dev)
* **Pacotes**: 
    * `flutter_launcher_icons`: Utilizado para a geração automática dos ícones de launcher.

---

## ⚙️ Configurações Técnicas

### Estrutura de Cores (Hex)

| Elemento | Hexadecimal | Cor |
| :--- | :--- | :--- |
| Verde IFSP | `#32A041` | 🟢 |
| Vermelho IFSP | `#E40513` | 🔴 |

### Instalação de Dependências e Ícones

Para rodar este projeto localmente e gerar os ícones personalizados, utilize o seguinte comando no terminal:


dart run flutter_launcher_icons

---

## 📂 Organização do Projeto

├── assets/

│   └── app.png          # Ícone original da calculadora

├── lib/

│   └── main.dart        # Código fonte principal

├── pubspec.yaml         # Configuração de assets e bibliotecas

└── README.md            # Documentação do projeto

---

## 📱 Demonstração em Vídeo
Confira o aplicativo em funcionamento:

🎥 **[CLIQUE AQUI PARA VER O VÍDEO DO APP](./media/calculador_media.mp4)**

---

## 📚 Créditos

Projeto acadêmico desenvolvido para a disciplina **Desenvolvimento para Android 1 – D2DM1**,   
ministrada pelo professor **Carlão (IFSP)**. 


## 🙋‍♂️

🔗 Conecte-se comigo

[LinkedIn - Márcio Adriano](https://www.linkedin.com/in/mads1974/)



