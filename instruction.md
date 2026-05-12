# Implement Alert Shortcode for Callout Boxes

## Overview
Implement a new `alert` shortcode that renders styled callout boxes in Zola. This shortcode will allow content authors to create visually distinct alert messages for important information, warnings, errors, and success messages.

## Requirements

### Basic Functionality
The alert shortcode must:
1. Accept a `type` parameter with values: `info`, `warning`, `error`, or `success`
2. Accept an optional `title` parameter for the alert heading
3. Render the body content as Markdown
4. Apply appropriate CSS classes based on the alert type
5. Default to `info` type if not specified

### Shortcode Syntax

**With title:**
```
{% alert(type="warning", title="Important Note") %}
This is a **warning** message with *markdown* support.

- List items work
- Multiple paragraphs work
{% end %}
```

**Without title:**
```
{% alert(type="error") %}
An error occurred while processing your request.
{% end %}
```

**Minimal usage:**
```
{% alert() %}
This defaults to info type.
{% end %}
```

### Expected HTML Output

For the warning example above, the output should be:
```html
<div class="alert alert-warning">
  <div class="alert-title">Important Note</div>
  <div class="alert-content">
    <p>This is a <strong>warning</strong> message with <em>markdown</em> support.</p>
    <ul>
      <li>List items work</li>
      <li>Multiple paragraphs work</li>
    </ul>
  </div>
</div>
```

For the error example without title:
```html
<div class="alert alert-error">
  <div class="alert-content">
    <p>An error occurred while processing your request.</p>
  </div>
</div>
```

### Behavior Specifications

1. **Type Parameter**:
   - Must be one of: `info`, `warning`, `error`, `success`
   - Case-sensitive (lowercase only)
   - Defaults to `info` if omitted
   - Invalid types should fall back to `info`

2. **Title Parameter**:
   - Optional
   - Rendered as plain text (not markdown)
   - When present, wrapped in `<div class="alert-title">`
   - When absent, no title div should be rendered

3. **Body Content**:
   - Must be processed as Markdown
   - Supports all standard markdown features (bold, italic, lists, code blocks, links, etc.)
   - Supports nested shortcodes
   - Wrapped in `<div class="alert-content">`

4. **CSS Classes**:
   - Outer div: `alert alert-{type}` (e.g., `alert alert-warning`)
   - Title div (if present): `alert-title`
   - Content div: `alert-content`

### Edge Cases to Handle

1. **Empty body**: Should render empty content div
2. **Nested shortcodes**: Shortcodes within alert body should be processed
3. **Multiple alerts**: Multiple alerts on same page should work independently
4. **Alerts in lists**: Alerts inside list items should render correctly
5. **Special characters**: Title with quotes, body with code blocks
6. **Whitespace**: Leading/trailing whitespace in body should be handled properly

### Integration Requirements

1. The shortcode must work with Zola's existing shortcode system
2. Must not break existing shortcodes (youtube, etc.)
3. Must work in both pages and sections
4. Must be compatible with Zola's markdown rendering pipeline

## Testing Criteria

Your implementation will be tested with:

1. **Basic rendering**: Alerts with all four types render correctly
2. **Title handling**: Alerts with and without titles
3. **Markdown processing**: Bold, italic, lists, code blocks in body
4. **Default behavior**: Omitted type defaults to info
5. **Invalid input**: Invalid type falls back to info
6. **Nested content**: Shortcodes within alerts work correctly
7. **Existing functionality**: Other shortcodes continue to work
8. **Edge cases**: Empty bodies, special characters, multiple alerts

## Implementation Notes

- The shortcode template should be placed in the appropriate location for Zola to discover it
- Follow Zola's existing patterns for shortcode implementation
- Look at existing shortcodes like `youtube` for reference
- Ensure proper HTML escaping where needed
- The implementation should be minimal and focused on the requirements

## What NOT to Implement

- JavaScript for dismissible alerts (CSS only)
- Icons or images (CSS classes only)
- Animation or transitions
- Server-side logic beyond template rendering
- Configuration options (keep it simple)

Focus on the core functionality: a shortcode that renders styled alert boxes with markdown support.
