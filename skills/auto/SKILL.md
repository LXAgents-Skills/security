---
name: auto
description: The index of every skill in the lxagents-security plugin - title, id, description, trigger and untrigger - read at the start of every session so each skill is read only when its trigger is true and its untrigger is false. Use this skill at the start of every session, before choosing which skill to read, and whenever a skill in this plugin is added, renamed, redescribed or removed.
---

# Auto

This plugin gives security guidance for Python, JavaScript/TypeScript, and Go code. It is active in every session.

Every skill in this plugin stands alone and never names another. This index is the one place
that lists them together. Read a skill from where it is installed when its trigger is true
and its untrigger is false, and never copy its content anywhere.

## Skills

### Security Best Practices

- **Id:** `lxagents-security:security-best-practices`
- **Description:** Language- and framework-specific security best practices, secure-by-default coding guidance, and security review and vulnerability report workflow for Python (Django, FastAPI, Flask), JavaScript and TypeScript (Express, Next.js, React, Vue, jQuery, vanilla browser frontends) and Go (standard library, net/http backends). Use this skill whenever the user asks for security best practices, a security review, audit or report, help hardening or fixing vulnerabilities, or secure-by-default code in one of those languages or frameworks, even if they only say "make this secure" or "check this for security issues"; it routes to the right reference guide for each language and framework in scope. Do not use it for general code review, debugging, or non-security tasks, or for languages it does not cover.
- **Trigger:** The user asks for security best practices, a security review, audit or report, help hardening or fixing vulnerabilities, or secure-by-default code in Python, JavaScript/TypeScript, or Go, even if they only say "make this secure".
- **Untrigger:** The task is general code review, debugging, or non-security work, or uses a language the skill does not cover.
