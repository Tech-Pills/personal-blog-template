# Personal Blog Template

A modern, performance-optimized Jekyll blog template with automated image optimization, CI/CD, and SEO features.

## ✨ Features

- **Performance-First**: WebP image optimization with responsive breakpoints
-  **Responsive Design**: Mobile-first approach with Minima dark theme
- **SEO Optimized**: Built-in meta tags, sitemaps, and structured data
- **Automated CI/CD**: GitHub Actions for deployment, testing, and monitoring
- **Performance Monitoring**: Lighthouse CI for Core Web Vitals tracking
- **Smart Image Handling**: Automatic WebP conversion and responsive image generation
- **Content Management**: Structured post creation with comprehensive guides
- **Multi-Language Support**: Built-in support for multiple languages
- **Raw Content Management**: Organized system for drafts and ideas
- **Developer-Friendly**: Comprehensive documentation and automation

## Quick Start

### 1. Use This Template
Click "Use this template" or fork this repository to your GitHub account.

### 2. Customize Your Site
Edit `_config.yml` with your information:

```yaml
title: Your Blog Title
author: Your Name
email: your.email@example.com
description: Your blog description
domain: yourusername.github.io
url: https://yourusername.github.io
repository: yourusername/yourusername.github.io

# Social profiles
github_username: yourusername
linkedin_username: your-linkedin-username
twitter_username: yourtwitterhandle
```

### 3. Enable GitHub Pages
1. Go to repository Settings → Pages
2. Set source to "GitHub Actions"
3. Your site will be available at `https://yourusername.github.io`

### 4. Install Dependencies (for local development)
```bash
bundle install
```

### 5. Run Locally
```bash
bundle exec jekyll serve --livereload
```

## Writing Posts

### Create a New Post
```bash
# 1. Create post file
touch _posts/$(date +%Y-%m-%d)-your-post-title.markdown

# 2. Create image directory
mkdir -p assets/images/posts/your-post-title

# 3. Add images and optimize
./scripts/optimize-images.sh
```

### Post Structure
```yaml
---
layout: post
title: "Your Post Title"
excerpt: Brief description for SEO and previews
date: 2024-01-15 10:00:00 -0500
categories: [category1, category2]
tags: [tag1, tag2, tag3]
author: Your Name
image: /assets/images/posts/your-post-title/hero-image.png
---

Your content here...
```

For detailed instructions, see [Writing Posts Guide](_docs/WRITING_POST.md).

## Image Optimization

This template includes an automated image optimization system:

```bash
# Optimize all images in post folders
./scripts/optimize-images.sh
```

**Features:**
- Converts images to WebP format (50-70% size reduction)
- Generates responsive versions for hero images (400px, 800px, 1200px)
- Maintains original files as fallbacks
- Cross-platform support (macOS, Linux)

**Example responsive image usage:**
```html
<picture>
  <source media="(max-width: 480px)" srcset="/assets/images/posts/post-slug/optimized/hero-400.jpg">
  <source media="(max-width: 768px)" srcset="/assets/images/posts/post-slug/optimized/hero-800.jpg">
  <img src="/assets/images/posts/post-slug/optimized/hero-1200.jpg" alt="Description" loading="eager">
</picture>
```

## Automated Workflows

### GitHub Actions
- **Deployment**: Automatic Jekyll build and GitHub Pages deployment
- **Performance**: Lighthouse CI monitoring with performance thresholds
- **Quality**: Link checker for content validation
- **Maintenance**: Monthly dependency updates

### Performance Monitoring
The template includes Lighthouse CI with these thresholds:
- Performance: 80% (warning)
- Accessibility: 90% (error)
- Best Practices: 80% (warning)  
- SEO: 90% (error)

## Customization

### Theme
The template uses Minima with dark skin. Customize in `_config.yml`:
```yaml
minima:
  skin: dark  # or auto, classic, dark, solarized
```

### Favicon
Replace files in `assets/favicons/` with your own favicon package.

### Social Links
Update social profiles in `_config.yml`:
```yaml
minima:
  social_links:
    - { platform: github, user_url: "https://github.com/yourusername" }
    - { platform: linkedin, user_url: "https://linkedin.com/in/yourusername" }
```

## Multi-Language Support

Create content in multiple languages:

```bash
# Main language posts (default)
_posts/2024-01-01-my-post.md

# English versions
_en/2024-01-01-my-post.md
```

Set language in frontmatter:
```yaml
lang: en  # or pt-br, es, etc.
```

Cross-link between versions:
```markdown
> English version: [Post Title](/en/2024-01-01-my-post)
> Portuguese version: [Título do Post](/2024-01-01-my-post)
```

## Project Structure

```
├── _config.yml              # Site configuration
├── _includes/
│   └── head.html            # Enhanced head with SEO tags
├── _posts/                  # Default language blog posts
├── _en/                     # English language posts
├── _docs/
│   └── WRITING_POST.md      # Comprehensive writing guide
├── _raws/                   # Raw content and drafts
├── assets/
│   ├── images/              # Site images
│   └── favicons/            # Favicon package
├── scripts/
│   └── optimize-images.sh   # Advanced image optimization
├── .github/workflows/       # CI/CD workflows
│   ├── dependency-update.yml # Auto-update dependencies
│   ├── lighthouse.yml       # Performance monitoring
│   ├── link-checker.yml     # Link validation
│   └── pages.yml           # GitHub Pages deployment
└── lighthouserc.js         # Lighthouse CI configuration
```

## Development

### Local Development
```bash
# Install dependencies
bundle install

# Start development server
bundle exec jekyll serve --livereload

# Build for production
bundle exec jekyll build
```

### Adding Plugins
Add to `Gemfile` and `_config.yml`:
```ruby
# Gemfile
gem "plugin-name"
```

```yaml
# _config.yml
plugins:
  - plugin-name
```

## SEO Features

- **Meta Tags**: Automatic Open Graph and Twitter Card generation
- **Structured Data**: JSON-LD for better search engine understanding
- **Sitemaps**: Automatic XML sitemap generation
- **RSS Feed**: Built-in Atom feed for subscribers
- **Performance**: Optimized images and lazy loading

## Troubleshooting

### Image Optimization Issues
```bash
# Install required tools (macOS)
brew install webp imagemagick

# Install required tools (Ubuntu)
sudo apt-get install webp imagemagick

# Make script executable
chmod +x scripts/optimize-images.sh
```

### Jekyll Build Issues
```bash
# Clear cache
bundle exec jekyll clean

# Update dependencies
bundle update

# Check for errors
bundle exec jekyll doctor
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test locally
5. Submit a pull request

## License

This template is available as open source under the terms of the [MIT License](LICENSE).

## Acknowledgments

- Built with [Jekyll](https://jekyllrb.com/)
- Theme: [Minima](https://github.com/jekyll/minima)
- Hosted on [GitHub Pages](https://pages.github.com/)
- Performance monitoring by [Lighthouse CI](https://github.com/GoogleChrome/lighthouse-ci)

---

**Ready to start blogging?** 🚀

1. Customize `_config.yml`
2. Create your first post
3. Push to GitHub
4. Share your knowledge with the world!
