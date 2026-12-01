---
name: openspec-ru
description: >-
  Russian-language OpenSpec workflow.
  Use when the selected OpenSpec schema is exactly `adr` or the prompt explicitly requests `openspec-ru` or OpenSpec Ru.
  An explicit request applies regardless of the schema, including an unspecified or unknown schema.
  Otherwise, do not use for other schemas or when no schema is specified or confirmed.
  Work artifacts use Russian. Translate artifacts to English before archive.
  Does not modify `openspec/config.yaml`.
license: MIT
---

# OpenSpec на русском

Правила поверх стандартных `/opsx:*` workflow. `openspec/config.yaml` проекта
не менять — он коммитится в репозиторий и должен оставаться общим.

## Приоритет

### Условие применения

Если промпт явно требует использовать `openspec-ru` или OpenSpec Ru, применять skill независимо от схемы.
Явный запрос действует и тогда, когда схема не указана или неизвестна.
Простое упоминание skill без требования его использовать не активирует skill.

Без явного запроса применять skill только тогда, когда выбранная схема OpenSpec называется ровно `adr`.
В этом случае определять схему в порядке приоритета OpenSpec:

1. Явный параметр `--schema` текущей команды.
2. Поле `schema` в `.openspec.yaml` выбранного change.
3. Поле `schema` в `openspec/config.yaml` выбранного проекта или store.

Без явного запроса не применять правила skill, если схема другая, не указана или её не удалось определить.
Продолжать стандартный workflow без перевода артефактов по правилам этого skill.
Наличие `openspec/`, команды `/opsx:*`, просьба архивировать или упоминание ADR сами по себе не активируют skill.
При bulk archive без явного запроса проверять схему каждого change отдельно.
Не менять схему или конфигурацию проекта ради активации skill.

### Язык проекта

Если `openspec instructions ...` проекта явно задаёт язык в `context` —
слушать проект. Иначе действуют правила ниже.

## Пока идёт работа — русский

Всё общение с пользователем и все артефакты change (`proposal.md`,
`design.md`, `tasks.md`, `specs/**/spec.md`) — на русском.

На английском остаются:

- структурные заголовки OpenSpec: `## ADDED Requirements`,
  `## MODIFIED Requirements`, `## REMOVED Requirements`,
  `## RENAMED Requirements`, `### Requirement:`, `#### Scenario:`,
  `## Purpose`, `## Requirements`;
- ключевые слова `SHALL` / `MUST` — на них завязана валидация;
- имена changes (kebab-case), пути, код, команды, технические термины.

Заголовок `### Requirement: <name>` существующего требования в блоках
MODIFIED / REMOVED / RENAMED — это идентификатор. Копировать его из
`openspec/specs/<capability>/spec.md` как есть, не переводить, иначе merge
при архивации не найдёт, что менять. Новые требования в ADDED можно
называть по-русски.

## Финализация — английский

Когда пользователь просит заархивировать change или запускает
`/opsx:archive` / `/opsx:bulk-archive`, перед стандартным workflow:

1. Перевести на английский in-place все артефакты в папке change:
   `proposal.md`, `design.md`, `tasks.md`, `specs/**/spec.md`.
   Не менять структуру, заголовки, чекбоксы `- [x]`, код, пути, `SHALL`/`MUST`.
   Заголовки `### Requirement:` из ADDED переводятся; из MODIFIED / REMOVED /
   RENAMED — остаются как в основном спеке.
2. Прогнать `openspec validate --change <name>` (с `--store <id>`, если
   выбран store). При ошибках — починить перевод, не архивировать.
3. Дальше идти обычным archive workflow без изменений. Дельты уже
   английские, поэтому основные спеки в `openspec/specs/` и папка в
   `changes/archive/` получаются на английском.

Переводить до sync, а не во время: после merge archive сверяет дельту с
основным спеком, и русская дельта против английского спека ломает проверку.
