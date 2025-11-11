#!/bin/bash

echo "Starting PHP development container setup..."

# Create local directories
mkdir -p ~/.local/bin
mkdir -p ~/.composer

# Install Composer to user local bin
echo "Installing Composer..."
curl -sS https://getcomposer.org/installer | php -- --install-dir=$HOME/.local/bin --filename=composer

# Make composer executable
chmod +x ~/.local/bin/composer

# Add to PATH for current session
export PATH="$HOME/.local/bin:$PATH"

# Add to PATH permanently
if ! grep -q 'export PATH="$HOME/.local/bin:$PATH"' ~/.bashrc; then
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
fi

# Install Laravel installer globally using the local composer
echo "Installing Laravel installer..."
~/.local/bin/composer global require laravel/installer

# Add Composer global bin to PATH
if ! grep -q 'export PATH="$PATH:$HOME/.composer/vendor/bin"' ~/.bashrc; then
    echo 'export PATH="$PATH:$HOME/.composer/vendor/bin"' >> ~/.bashrc
fi

echo "Setup completed successfully!"
echo "PHP version: $(php -v | head -1)"
echo "Composer version: $(~/.local/bin/composer --version 2>/dev/null || echo 'Composer installation failed')"

# Create a convenient alias for composer
echo "Creating composer alias..."
if ! grep -q 'alias composer=' ~/.bashrc; then
    echo 'alias composer="~/.local/bin/composer"' >> ~/.bashrc
fi

echo ""
echo "To use composer in this session, run: export PATH=\"\$HOME/.local/bin:\$PATH\""
echo "Or restart your terminal session."
