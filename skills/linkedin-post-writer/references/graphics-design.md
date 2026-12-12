# Graphics: carousels and animations

Design principles adapted from Google Gemini's gemini-frontend-design skill (Apache-2.0), rewritten for LinkedIn carousels and short animations.

Read this file before designing any carousel, static graphic or animation. The goal is work that looks personal and expensive, as if it cost thousands of pounds, never a template with words dropped in.

## When and how
- Suggest a graphic only when it would genuinely make the post land harder (about 1 in 4 posts at most). Make one whenever the user asks. Build once the user agrees, or straight away if they asked.
- **Tools:** check which artifact types the session offers. Carousels and static graphics: use a Design artifact type if it's listed and can export the format below; otherwise use the available design and PDF skills. Animations: use a Motion artifact type if one is listed and it can export a video file in LinkedIn's format; otherwise use the video-making skill.
- **House style:** before designing, check the House style section of the profile, apply it, and mention in one line which style you're using so the user can change it. New or changed preferences are saved there (see `profile-and-setup.md`).

## Formats
**Carousel**
- A PDF, uploaded to LinkedIn as a document post.
- 6-8 slides, portrait 4:5 (1080 x 1350 px). Keep each slide quick to read: carousels that people abandon part-way lose visibility.
- Slide 1: the hook. Middle slides: one point each. Last slide: a short summary, the question or closing line, and the carousel title line from the profile.
- The user's name and title line on every slide.
- The accompanying post is shorter: 60-120 words (hook, why it matters, a pointer to the document, the ending).
- The post can say "Swipe through" or a natural variation; the slides themselves never carry swipe cues.

**Animation**
- Square (1:1) unless the user or their house style says otherwise.
- File type, length, captions and file size follow LinkedIn's current video recommendations: check LinkedIn's help pages when building rather than relying on memory.
- Must work with the sound off.

## 1. A visual direction personal to the post
- **House style first.** If one is saved, commit to it fully. If the user asks for a particular look, mood or level of restraint, lean into it wholeheartedly.
- **Otherwise, take the look from the story.** Draw palette, contrast and layout from the real world of the post: the work, the setting, the industry, the people. Avoid generic corporate defaults (blue gradients, cogs, circuit lines, handshake icons).
- **Look beyond the default AI palettes** (beige or cream with rust or terracotta; dark slate with neon purple). Consider bold blocks of colour; deep ink, forest or marine darks; cool stone or silver; crisp gallery white with one strong accent.
- **Use something real.** Ask for real material where it would help: a work or team photo (with permission from the people in it), a sketch or whiteboard, a phrase the user actually said.
- **One clear idea,** carried through every slide or frame.

## 2. Typography
- At most two font families: one versatile family across weights, or a deliberate pairing. A strong geometric or grotesque sans often leads better than a display serif plus a generic sans.
- At most three text sizes across the content slides (heading, body, small). Separate subheadings and labels by weight and colour, not extra sizes. The cover headline is exempt: large and confident.
- Body text and lists stay the same size. Sentence case. No small labels in spaced-out capitals. Tighten letter spacing slightly on large headlines.
- Minimum text size 32 px on a 1080 x 1350 px slide.
- All text follows the output rules and the humanising rules: no filler, no stacked adjectives, headings that lead with the benefit. Keep the user's own words exactly as written.

## 3. The cover does the heavy lifting
- The headline takes the full width or the centre. Never squeeze it into a half-width column beside a picture box.
- At most one or two short supporting lines (25 words or fewer). No strip of statistics or metadata along the bottom.
- Choose the layout for each post. Options to adapt, combine or invent from:
  - **Monumental headline:** a huge centred headline with one short supporting line.
  - **Full-bleed photo:** a real photo filling the slide, with type in a clean, high-contrast area, without a murky dark overlay.
  - **Layered depth:** big lettering behind a cut-out of the user or an object, title anchored at the bottom.
  - **Poster type:** tightly stacked oversized type over bold blocks of colour, shapes running off the edges, or a diagonal across open space.
- In animation, the opening frame plays the same role: strong enough to stop the scroll.

## 4. Every slide keeps the ambition
- Vary the pace after the cover: a full-bleed slide, an asymmetric split, a single bold statement, a simple diagram, a quote slide. Never a run of identical text boxes.
- Carry the cover's colour confidence to the last slide.
- One point per slide; if it needs more than 1-3 short lines, split it.

## 5. Imagery
- Only where it earns its place, and a different visual on each slide that uses one.
- Order of preference: the user's own photos (with permission), then custom illustration or vector graphics made for this post, then no image.
- Never stock photos, guessed web image links, client logos, other people's trademarks, or AI-generated images of real people.
- Keep lighting, palette and illustration style consistent. Leave clean space so text meets contrast requirements without heavy overlays.

## 6. Motion
- Motion must have a purpose: lines entering one after another, a diagram building step by step, a number counting up to a real figure. No idle bobbing, spinning or looping decoration.
- Brisk "ease-out" entrances, never sluggish "ease-in".
- Every key frame, especially the first and last, must be legible when paused.

## 7. Avoid
- Eyebrow labels or kickers above headings.
- Decorative chips, badges, pills or tags.
- Decorative numbering ("01", "[1/6]") unless the content really is a numbered sequence. A small slide number at the bottom is fine.
- Fake cues: "SCROLL", "SWIPE", arrows pointing right, "LIVE" dots, rotated edge text.
- Boxes inside boxes. Group with space, a thin rule or a tint.
- More than one call to action. Headlines split with an italic line break for effect.

## 8. Check before sending
Render the output and look at every slide or frame at full size. Check:
- **Phone size:** readable at roughly phone width; nothing tiny.
- **No clipped or overlapping text,** nothing running off the edge or colliding with the name line.
- **Contrast:** WCAG AA (at least 4.5:1).
- **Typography:** no more than two families and three text sizes on content slides; sentence case.
- **Words:** output rules, no AI tells, facts true.
- **Consistency:** one visual idea, palette and house style throughout; name and title line on every slide.
- **Format:** carousel is a 6-8 slide PDF at 4:5; animation is square (unless asked otherwise) in LinkedIn's recommended format.

Fix everything in one focused pass, check again, then give the file to the user with whatever file-sharing tool the session offers (or as a download link if there isn't one), named like `Carousel - Topic - 2026-12-08.pdf`.
