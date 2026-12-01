# Website architecture and current references

Recheck current releases, installation guides, and migration guides before installing dependencies. Exact local reference commits are recorded in `docs/source-repositories.tsv`.

## Decision table

| Need | Starting point | Why | Main cost |
|---|---|---|---|
| Content site, forms, dashboard, mostly server state | A verified Pony HTTP library, server-rendered HTML, and CSS; add htmx for partial updates | Server rendering, small client surface, progressive enhancement | Interactive client behavior needs deliberate design |
| Reusable HTML components | Application-owned Pony rendering functions with contextual output escaping | Components stay in the application's type and test system | Escaping and component boundaries need deliberate design |
| Partial page updates without a client framework | htmx 2.x | HTML fragments and request/response model | Focus, history, errors, race handling, and accessibility still need design |
| Utility CSS with project tokens | Tailwind CSS or plain CSS custom properties | Consistent design system and responsive layout | Utility class volume and build tooling; semantics remain the author's responsibility |
| Rich client workflow, offline state, complex editor | React + Vite + TypeScript with a Pony API | Established component/tooling ecosystem | Bundle size, client state, hydration/SPA behavior, and API complexity |

Do not adopt every layer at once. A small application can start with Pony-rendered HTML, plain CSS tokens, and htmx only where partial updates improve the workflow. A rich application can use React/Vite without also introducing htmx.

Use `ponylang-coding-source/` to inspect available Pony HTTP, routing, templating, and testing implementations before selecting a dependency. A front-end repository does not supply the Pony server or its security controls.

## Current evidence

- **htmx:** official documentation describes HTML-driven AJAX and progressive enhancement; 2.x is the current major line. https://htmx.org/docs/
- **WCAG:** W3C WCAG 2.2 is the accessibility reference, including focus visibility/obscuring, target size, redundant entry, and accessible authentication. https://www.w3.org/TR/WCAG22/
- **Local front-end references:** `repo/htmx`, `repo/tailwindcss`, `repo/react`, `repo/vite`, `repo/TypeScript`, and `repo/material-web` under the team workspace.

## Dependency checks

Before installation:

1. Read the current official installation and migration guides.
2. Check the exact available version with the project's package manager, including Corral for Pony dependencies and the selected JavaScript package manager for browser dependencies.
3. Check licenses, transitive dependencies, and vulnerability evidence relevant to the project.
4. Prefer self-hosted production assets and explicit integrity controls to an unmanaged CDN.
5. Record the selected version and command in the project.

## Testing tools

Use Pony handler/render tests for server behavior. Use Playwright or the project's existing browser runner for real workflows, and axe-core or the existing accessibility scanner for automated checks. Add visual regression only where screenshots are deterministic enough to review. These tools supplement, rather than replace, keyboard and assistive-technology evaluation.
