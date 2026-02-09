# Mini Helpdesk

Jednoduchý systém pro správu ticketů a technické podpory.

## Funkce

- Vytváření, úprava a mazání ticketů
- Sledování stavu (Nový, V řešení, Hotovo) s barevnými štítky
- Systém komentářů s časovými razítky
- Vyhledávání ticketů podle názvu nebo popisu
- Filtrování podle stavu
- Bootstrap 5 rozhraní

## Screenshots

### Seznam ticketů
![Tickets List](screenshots/tickets-list.png)
*Hlavní stránka se seznamem všech ticketů s barevnými statusovými štítky a počtem komentářů*

### Formulář pro vytvoření ticketu
![New Ticket Form](screenshots/new-ticket-form.png)
*Formulář pro vytvoření nového ticketu s validacemi*

### Vyplněný formulář
![New Ticket](screenshots/new-ticket.png)
*Připravený ticket před odesláním*

### Úspěšně vytvořený ticket
![Ticket Created](screenshots/ticket-created.png)
*Potvrzení po úspěšném vytvoření ticketu*

### Seznam ticketů po vytvoření
![Tickets After Create](screenshots/tickets-after-create.png)
*Aktualizovaný seznam ticketů s nově vytvořeným*

### Přidání komentáře
![Add Comment](screenshots/add-comment.png)
*Formulář pro přidání komentáře k ticketu*

### Detail ticketu s komentáři
![Ticket with Comments](screenshots/ticket-detail-with-comments.png)
*Zobrazení ticketu s komentáři a časovými razítky*

### Změna statusu ticketu
![Status Updated](screenshots/ticket-status-updated.png)
*Ticket s aktualizovaným statusem*

### Aplikované vyhledávání a filtry
![Search Filter Applied](screenshots/search-filter-applied.png)
*Výsledky po aplikaci vyhledávání a filtrování podle statusu*

## Technologie

- Ruby 3.x
- Rails 8.0
- SQLite3
- Bootstrap 5
- Turbo

## Instalace

### Požadavky

- Ruby 3.x
- Node.js
- SQLite3

### Nastavení

Naklonujte a nainstalujte:
```bash
git clone https://github.com/LiudmilaTa/Mini_Helpdesk.git
cd Mini_Helpdesk
```

Nainstalujte závislosti:
```bash
bundle install
```

Nastavte databázi:
```bash
rails db:create
rails db:migrate
```

(Volitelné) Načtěte demo data:
```bash
rails db:seed
```

Spusťte server:
```bash
rails server
```

Otevřete `http://localhost:3000` ve vašem prohlížeči (automaticky přesměruje na seznam ticketů)

## Použití

### Tickety

Vytvořte nový ticket s názvem, popisem a stavem. Minimální požadavky:
- Název: alespoň 3 znaky
- Popis: alespoň 10 znaků

Vyhledávejte podle textu nebo filtrujte podle stavu na stránce ticketů.

### Komentáře

Otevřete jakýkoliv ticket a přidejte komentáře dole. Komentáře jsou seřazeny od nejnovějších.

## Validace

```ruby
# app/models/ticket.rb
validates :title, presence: true, length: { minimum: 3, maximum: 255 }
validates :description, presence: true, length: { minimum: 10 }

# app/models/comment.rb
validates :content, presence: true, length: { minimum: 2, maximum: 1000 }
```

## Implementace vyhledávání

Tickety lze vyhledávat podle názvu nebo popisu a filtrovat podle stavu:

```ruby
# app/controllers/tickets_controller.rb
def index
  @tickets = Ticket.all
  
  if params[:search].present?
    search_term = "%#{params[:search]}%"
    @tickets = @tickets.where("title LIKE ? OR description LIKE ?", search_term, search_term)
  end
  
  if params[:status].present?
    @tickets = @tickets.where(status: params[:status])
  end
end
```

## Testování

Příprava testovací databáze:

```bash
rails db:test:prepare
```

Spuštění testů:

```bash
rails test
```

**Poznámka:** Automaticky generované testy vyžadují úpravu:
- **CommentsController** - testy očekávají standalone routes (např. `/comments/:id`) místo nested resource (`/tickets/:ticket_id/comments`)
- **Fixtures** - testovací data neodpovídají validacím modelů (minimální délky polí)

Samotná aplikace funguje správně, testy je třeba adaptovat na implementovanou architekturu. V produkčním projektu by bylo nutné přepsat testy podle skutečné maršrutizace a vytvořit validní fixtures.

## Aktuální omezení

Toto je základní verze bez systému uživatelů. Kdokoliv může vytvářet, upravovat a mazat tickety. Pro produkční použití by bylo potřeba přidat:

## Co by mohlo být přidáno

- **Autentizace a autorizace** - přihlášení uživatelů, role (admin, podpora, uživatel)
- **Přiřazování ticketů** - konkrétnímu pracovníkovi podpory
- **Vlastnictví ticketů** - uživatel vidí pouze své tickety
- E-mailová upozornění při změnách
- Přílohy souborů k ticketům
- Úrovně priority (nízká, střední, vysoká, kritická)
- Historie změn ticketu
- Dashboard se statistikami


