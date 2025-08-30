module.exports = {
  ci: {
    collect: {
      staticDistDir: './_site',
      numberOfRuns: 3,
      url: [
        'http://localhost/index.html',
        'http://localhost/about/index.html'
      ]
    },
    assert: {
      assertions: {
        'categories:performance': ['warn', {minScore: 0.8}],
        'categories:accessibility': ['error', {minScore: 0.9}],
        'categories:best-practices': ['warn', {minScore: 0.8}],
        'categories:seo': ['error', {minScore: 0.9}]
      }
    },
    upload: {
      target: 'temporary-public-storage'
    }
  }
};