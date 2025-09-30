const { algoliasearch, instantsearch } = window;

const searchClient = algoliasearch(
  'Z1LKBOALVV',
  '2892b1a8200c1d1940f26be9561846f2'
);

const search = instantsearch({
  indexName: 'customer care advanced search',
  searchClient,
  future: { preserveSharedStateOnUnmount: true },
  insights: true,
});

search.addWidgets([
  instantsearch.widgets.searchBox({
    container: '#searchbox',
  }),
  instantsearch.widgets.hits({
    container: '#hits',
  }),
  instantsearch.widgets.configure({
    hitsPerPage: 8,
  }),
  instantsearch.widgets.dynamicWidgets({
    container: '#dynamic-widgets',
    fallbackWidget({ container, attribute }) {
      return instantsearch.widgets.panel({
        templates: { header: () => attribute },
      })(instantsearch.widgets.refinementList)({
        container,
        attribute,
      });
    },
    widgets: [],
  }),
  instantsearch.widgets.pagination({
    container: '#pagination',
  }),
]);

search.start();
