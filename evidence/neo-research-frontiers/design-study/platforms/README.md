# Platform design architecture study — Shopify, Wix, Squarespace

Author: Uncle Ted. • December 24, 2026 Central

Thirty-six official public product/help/developer documents read; no sign-in, account modifications, transactions, code copying or live UI tests. The documented capabilities below are first-party behavior, not knowledge of the providers' private implementation. Original lessons are for Axiom; no product deployment.

## Shopify — lifecycle and commerce truth
- [Home](https://www.shopify.com/): user-goal navigation across building, selling, operating, marketing and measuring; put primary task first, then progressive disclosure.
- [Pricing](https://www.shopify.com/pricing): capability ladder by scale and needs; separate base access from fees and paid execution, verify local prices before spending or quoting.
- [Admin overview](https://help.shopify.com/en/manual/shopify-admin/shopify-admin-overview): stable core navigation, cross-record search, tenant switch and actionable scoped alerts.
- [Products](https://help.shopify.com/en/manual/products): canonical product records, inventory, variants, collections and media; multiple surfaces use the same record, rather than duplicating records per view.
- [Theme editor](https://help.shopify.com/en/manual/online-store/themes/customizing-themes/theme-editor/features-overview): three areas (structure, preview, inspector), scoped settings, draft/current distinction, undo/redo and responsive previews.
- [Checkout](https://help.shopify.com/en/manual/checkout-settings): inventory validation and bounded reservation around payment submit. Separate quote, approval, reservation, execution and receipt; support test-only transactions.
- [Order statuses](https://help.shopify.com/en/manual/fulfillment/managing-orders/order-status): independent payment, order, fulfillment and return states prevent false completion.
- [Reports](https://help.shopify.com/en/manual/reports-and-analytics/shopify-reports/): summary cards link to detailed queries; saved views reuse the same data and permissions.
- [Marketing](https://help.shopify.com/en/manual/promoting-marketing/create-marketing): objective, channels and attributed campaign outcomes separate; consent and approval at the activation boundary.
- [APIs](https://shopify.dev/docs/apps/build/apis): contextual APIs with distinct admin, storefront and buyer trust levels; sandbox extension functions and versioned event contracts.
- [Access scopes](https://shopify.dev/docs/apps/build/authentication-authorization/manage-access-scopes): authorize minimum scopes and discover actual grants.
- [Authentication](https://shopify.dev/docs/apps/build/authentication-authorization): separate staff/session contexts and installed-store automation; do not hand broad credentials to every instance.

## Wix — declarative presentation, content and extensible operations
- [Responsive site comparison](https://support.wix.com/en/article/creating-responsive-sites-with-wix) and [Studio editor](https://support.wix.com/en/article/wix-studio-about-the-studio-editor): one tree with responsive constraints, inherited rules, explicit breakpoint overrides; gesture-defined layout, inspector, reusable sections and live previews.
- [Site styles](https://support.wix.com/en/article/studio-editor-about-site-styles): global type/color/transition/width controls, token inheritance and scoped overrides.
- [CMS overview](https://support.wix.com/en/article/cms-content-management-system-an-overview) and [Dynamic pages](https://support.wix.com/en/article/cms-about-dynamic-pages): typed collections separated from templates; stable slugs, list/detail views, access-aware bindings and data-shape previews.
- [Stores](https://support.wix.com/en/article/wix-stores-about-wix-stores): storefront presentation is separate from inventory, payments, shipping and member/order records.
- [Bookings](https://support.wix.com/en/article/wix-bookings-about-wix-bookings): model service availability and resource constraints independently of calendar UI; expose cancellation policy and distinct states.
- [Dashboard](https://support.wix.com/en/article/about-your-wix-dashboard): context switch, favorites, universal search across records/tools and scoped business analytics. Separate design/edit mode from operation mode.
- [Hosting and export](https://support.wix.com/en/article/exporting-or-embedding-your-wix-site-elsewhere): managed publishing/hosting/CDN and transparency about runtime export limitations; Axiom should favor portable formats and honest dependency disclosure.
- [SEO settings](https://support.wix.com/en/article/customizing-your-seo-settings-1420929): compile metadata/route rules, allow per-record overrides, preserve redirects and validate publish readiness.
- [Development paths](https://dev.wix.com/docs/overview/platform-overview/development-paths) and [App extension](https://dev.wix.com/docs/build-apps/get-started/overview/how-apps-extend-wix): shared data services and versioned app extension slots; headless clients and components should obey explicit scopes and compatibility constraints.

## Squarespace — guided creation and cohesive style-to-publish
- [First site](https://support.squarespace.com/hc/en-us/articles/360043623311-Building-your-first-Squarespace-site): choose a goal and starter, then pages, sections and blocks; collections produce linked index/detail pages, preserving a clear primary action.
- [Fluid Engine](https://support.squarespace.com/hc/en-us/articles/6421525446541-Edit-your-site-with-Fluid-Engine): visual editing around a grid; provide guided snap, non-destructive preview, and duplicate before irreversible conversion.
- [Style controls](https://support.squarespace.com/hc/en-us/articles/205815788-Make-style-changes-to-your-site): scoped global typography/palette/button/spacing controls, section overrides, undo/redo.
- [Commerce](https://support.squarespace.com/hc/en-us/articles/206779077-Sell-on-Squarespace): a common product journey accommodates different physical/service/digital access models; don't collapse rights and payment into presentation.
- [Scheduling](https://help.acuityscheduling.com/hc/en-us/articles/16676870315661-Get-started-with-Acuity-Scheduling): separate availability, resources, permissions and payment/deposit arrangements; use the pattern for compute availability only with real quotes, caps and receipts.
- [Marketing](https://support.squarespace.com/hc/en-us/articles/360002098187-Marketing-your-Squarespace-site): consent-aware campaign lifecycle and brand-aligned appearance.
- [SEO checklist](https://support.squarespace.com/hc/en-us/articles/360002090267-SEO-checklist) and [Analytics](https://support.squarespace.com/hc/en-us/articles/206544167-Squarespace-Analytics): launch readiness checks for accessible metadata, routes and indexing; activity and conversion reports compare time ranges but don't prove causation.
- [Hosting vs domain](https://support.squarespace.com/hc/en-us/articles/215754007-Web-hosting-vs-domain-hosting): keep publication and domain ownership distinct.
- [Contributors](https://support.squarespace.com/hc/en-us/articles/115010355107-Contributors-basics): per-person permissions and revocation, authorship separate from sign-in/ownership.
- [Developer overview](https://developers.squarespace.com/) and [Commerce APIs](https://developers.squarespace.com/commerce-apis/overview): permissioned resource interfaces and signed asynchronous events; retain auditable data flow and verify capabilities, not assume universal UI CRUD.

## Independent Axiom curriculum: common successful grammar
1. Clear user goal and compact primary action; guided initial defaults plus bounded customization.
2. One semantic component tree, theme variables, responsive constraints and reversible edits.
3. Canonical records, typed relationships, reusable templates, private per-account state.
4. Separate preview/check from authorized publication and transaction; explicit lifecycle, idempotency, and rollback.
5. Search across authorized records, stable navigation, action-oriented dashboard, meaningful drilldowns and saved views.
6. Explicit scoped adapters, versioned schemas and callbacks; no global credentials to worker instances.
7. Optimize task completion, inclusivity and visual coherence together; measure keyboard, mobile, contrast, latency, no regression. Design experiments are not production releases.

Next: translate this vocabulary into original interface components, then have ten local candidate instances per module propose bounded improvements; independently test, retain notes, promote only verified winners and preserve rollback. Figma prototype uses native editable structure and a separate explicit approval path; not an unauthorized replica of Shopify/Wix/Squarespace.

