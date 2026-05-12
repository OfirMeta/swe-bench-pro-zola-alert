#!/bin/bash
# Reference solution for alert shortcode task
# This script applies the solution patch

set -e

# Create the alert shortcode template
mkdir -p test_site/templates/shortcodes

cat > test_site/templates/shortcodes/alert.html << 'EOF'
<div class="alert alert-{{ type | default(value="info") }}">
  {% if title %}
  <div class="alert-title">{{ title }}</div>
  {% endif %}
  <div class="alert-content">{{ body | markdown | safe }}</div>
</div>
EOF

echo "Alert shortcode template created successfully"

# Verify the template was created
if [ -f "test_site/templates/shortcodes/alert.html" ]; then
    echo "Solution applied successfully"
    exit 0
else
    echo "Failed to create alert shortcode template"
    exit 1
fi
