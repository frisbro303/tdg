// Code links: inline code naming something the site documents becomes a link to where it's documented.

/// Links inline code to what it names. The site labels each documented thing `<code:NAME>`, such as a reference
/// entry's heading `== `Axle.normSq` <code:Axle.normSq>`, and inline code anywhere on the site that names it links
/// there, on whichever page it is. A name may leave out a namespace in `namespaces`: with
/// `namespaces: ("Axle.",)`, `normSq` links to `<code:Axle.normSq>`. Code in headings isn't linked, nor code
/// that names nothing documented. Use as `#show: code-links.with(namespaces: ("Axle.",))` in a site file.
///
/// - namespaces (array): Prefixes a name may leave out, tried in order after the name itself.
/// - prefix (str): The labels' prefix.
/// Whether what is being laid out is in a heading, where code isn't linked. Headings set it.
#let in-heading = state("tdg-code-links-heading", false)

#let code-links(namespaces: (), prefix: "code:", body) = {
  show heading: it => in-heading.update(true) + it + in-heading.update(false)
  show raw.where(block: false): it => context {
    if in-heading.get() { return it }
    let names = (it.text,) + namespaces.map(n => n + it.text)
    let found = names.map(n => label(prefix + n)).find(l => query(l).len() > 0)
    if found == none { it } else { link(found, it) }
  }
  body
}
