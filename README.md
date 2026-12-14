# @capgo/capacitor-printer

Print documents, HTML, PDFs, images and the current web view from your Capacitor app with the native print dialogs on iOS and Android.

<a href="https://capgo.app/?ref=plugin_printer"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-printer" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_printer">➡️ Get started for free</a></h2>
  <p>14-day unlimited free trial. No credit card required</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_printer) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-printer` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-printer to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_printer) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_printer)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-printer/main/assets/github-social-preview.png" alt="@capgo/capacitor-printer for Capacitor apps" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **HTML**: `printHtml()` prints an HTML string.
- **PDF and files**: `printPdf()`, `printFile()` and `printBase64()` for device files and base64 data.
- **Web content**: `printWebView()` prints the current page and `printIframe()` prints an iframe.
- **Native dialogs**: `UIPrintInteractionController` on iOS and the Android print framework.
- **Platforms**: iOS, Android and Web. Web uses the browser print dialog.

## Why Capacitor Printer?

A **free and open-source** printing solution with comprehensive features:

- **Multiple formats** - Print HTML, PDFs, images, and base64 data
- **Native APIs** - Uses UIPrintInteractionController (iOS) and PrintManager (Android)
- **Web support** - Works across all platforms including web browsers
- **Print customization** - Support for CSS print styles and custom page names
- **Cross-platform** - Consistent API across iOS, Android, and Web

Perfect for invoice generation, report printing, document sharing, and any app requiring native printing capabilities.

## Documentation

The most complete doc is available here: https://capgo.app/docs/plugins/printer/

## Compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |
| v7.\*.\*       | v7.\*.\*                | On demand   |
| v6.\*.\*       | v6.\*.\*                | ❌          |
| v5.\*.\*       | v5.\*.\*                | ❌          |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation (e.g., plugin v9 for Capacitor 9). Only the latest major version is actively maintained.

## Migrating from v8 to v9

v9 of `@capgo/capacitor-printer` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-printer@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

## Install

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-printer` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capgo/capacitor-printer
npx cap sync
```

## Usage

```typescript
import { Printer } from '@capgo/capacitor-printer';

// Print HTML content
await Printer.printHtml({
  name: 'My Document',
  html: '<html><body><h1>Hello World</h1><p>This is a test document.</p></body></html>',
});

// Print PDF file
await Printer.printPdf({
  name: 'Invoice',
  path: 'file:///path/to/document.pdf',
});

// Print image from base64
await Printer.printBase64({
  name: 'Photo',
  data: 'JVBERi0xLjQKJeLjz9MKMyAwIG9iago8PC9UeXBlL...',
  mimeType: 'image/jpeg',
});

// Print current web view
await Printer.printWebView({
  name: 'Web Page',
});
```

<!-- capgo-related-plugins:start -->
## Related Capgo Plugins

### Related & complementary Capgo plugins

- [`@capgo/capacitor-file-opener`](https://github.com/Cap-go/capacitor-file-opener) ([docs](https://capgo.app/docs/plugins/file-opener/)) — Native AirPrint / Android PrintManager printing for PDFs, HTML, images, base64, and WebViews. Print counterpart to `capacitor-pdf-generator` and `capacitor-pdf-viewer`.
- [`@capgo/capacitor-pdf-generator`](https://github.com/Cap-go/capacitor-pdf-generator) ([docs](https://capgo.app/docs/plugins/pdf-generator/)) — Generate PDF files with `capacitor-pdf-generator` or print HTML/PDFs directly with `capacitor-printer`.

<!-- capgo-related-plugins:end -->

## API

<docgen-index>

* [`printBase64(...)`](#printbase64)
* [`printFile(...)`](#printfile)
* [`printHtml(...)`](#printhtml)
* [`printPdf(...)`](#printpdf)
* [`printIframe(...)`](#printiframe)
* [`printWebView(...)`](#printwebview)
* [`getPluginVersion()`](#getpluginversion)
* [Interfaces](#interfaces)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

### printBase64(...)

```typescript
printBase64(options: PrintBase64Options) => Promise<void>
```

Presents the printing UI to print files encoded as base64 strings.

**Platform Behavior:**
- **iOS**: Uses UIPrintInteractionController with base64 decoded data
- **Android**: Uses PrintManager with base64 decoded data
- **Web**: Creates a blob from base64 data and opens print dialog

**Performance Warning:**
Large files can lead to app crashes due to memory constraints when decoding base64.
For files larger than 5MB, it's recommended to use printFile() instead.

| Param         | Type                                                              | Description                                      |
| ------------- | ----------------------------------------------------------------- | ------------------------------------------------ |
| **`options`** | <code><a href="#printbase64options">PrintBase64Options</a></code> | - The base64 data and configuration for printing |

**Since:** 7.0.0

--------------------


### printFile(...)

```typescript
printFile(options: PrintFileOptions) => Promise<void>
```

Presents the printing UI to print device files.

**Platform Behavior:**
- **iOS**: Uses UIPrintInteractionController with file URL. Supports file:// paths or paths relative to app's documents directory.
- **Android**: Uses PrintManager with file path. Supports both content:// URIs and file:// paths.
- **Web**: Reads file and opens print dialog

**Supported File Types:**
- PDF documents (application/pdf)
- Images: JPEG, PNG, GIF, HEIC, HEIF

| Param         | Type                                                          | Description                                    |
| ------------- | ------------------------------------------------------------- | ---------------------------------------------- |
| **`options`** | <code><a href="#printfileoptions">PrintFileOptions</a></code> | - The file path and configuration for printing |

**Since:** 7.0.0

--------------------


### printHtml(...)

```typescript
printHtml(options: PrintHtmlOptions) => Promise<void>
```

Presents the printing UI to print HTML documents.

**Platform Behavior:**
- **iOS**: Renders HTML in WKWebView, then prints using UIPrintInteractionController
- **Android**: Renders HTML in WebView, then prints using PrintManager
- **Web**: Creates iframe with HTML content and triggers print dialog

**HTML Requirements:**
- Should be a complete HTML document with proper structure
- Can include inline CSS styles or style tags
- External resources (images, stylesheets) should use absolute URLs
- Print-specific CSS can be added using @media print rules

**CSS Print Styling:**
Use CSS media queries to customize print output:
- Control page breaks: page-break-before, page-break-after, page-break-inside
- Hide elements: display: none for no-print classes
- Adjust font sizes and colors for print

| Param         | Type                                                          | Description                                       |
| ------------- | ------------------------------------------------------------- | ------------------------------------------------- |
| **`options`** | <code><a href="#printhtmloptions">PrintHtmlOptions</a></code> | - The HTML content and configuration for printing |

**Since:** 7.0.0

--------------------


### printPdf(...)

```typescript
printPdf(options: PrintPdfOptions) => Promise<void>
```

Presents the printing UI to print PDF documents.

**Platform Behavior:**
- **iOS**: Uses UIPrintInteractionController with PDF file URL
- **Android**: Uses PrintManager with PdfDocument
- **Web**: Creates object URL and opens print dialog

**File Path Requirements:**
- **iOS**: Must be file:// path or relative to app's documents directory
- **Android**: Supports content:// URIs (from downloads, media store) or file:// paths
- **Web**: Must be accessible file path

| Param         | Type                                                        | Description                                        |
| ------------- | ----------------------------------------------------------- | -------------------------------------------------- |
| **`options`** | <code><a href="#printpdfoptions">PrintPdfOptions</a></code> | - The PDF file path and configuration for printing |

**Since:** 7.0.0

--------------------


### printIframe(...)

```typescript
printIframe(options: PrintIframeOptions) => Promise<void>
```

Presents the printing UI for content inside an iframe element.

Useful when the full HTML document is too large to pass to printHtml().

**Platform Behavior:**
- **iOS**: Evaluates JavaScript in the WebView to print the iframe content
- **Android**: Evaluates JavaScript in the WebView to print the iframe content
- **Web**: Finds the iframe and triggers its print dialog

| Param         | Type                                                              | Description                                |
| ------------- | ----------------------------------------------------------------- | ------------------------------------------ |
| **`options`** | <code><a href="#printiframeoptions">PrintIframeOptions</a></code> | - CSS selector and optional print job name |

**Since:** 8.0.19

--------------------


### printWebView(...)

```typescript
printWebView(options?: PrintWebViewOptions | undefined) => Promise<void>
```

Presents the printing UI to print web view content.

Prints the current content displayed in your app's web view.

**Platform Behavior:**
- **iOS**: Uses UIPrintInteractionController with WKWebView's view printable; `orientation`, `monochrome` and `paperSize` set where the print UI starts
- **Android**: Uses WebView.createPrintDocumentAdapter() with PrintManager; `orientation`, `monochrome` and `paperSize` set where the print dialog starts
- **Web**: Triggers window.print() for current page; only `name` applies, the page setup comes from CSS `@page`

**Print Styling:**
Supports CSS print media queries for customization. The web view's current
styles will be applied, including any @media print rules.

**Use Cases:**
- Print the current app screen/page
- Print web-based reports or dashboards
- Print user-generated content displayed in web view

| Param         | Type                                                                | Description                                                      |
| ------------- | ------------------------------------------------------------------- | ---------------------------------------------------------------- |
| **`options`** | <code><a href="#printwebviewoptions">PrintWebViewOptions</a></code> | - Optional print job `name` and the dialog's starting page setup |

**Since:** 7.0.0

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<{ version: string; }>
```

Get the native Capacitor plugin version.

Returns the hardcoded plugin version from native code (iOS/Android) or
package version (Web). This is useful for debugging and ensuring plugin
compatibility.

**Returns:** <code>Promise&lt;{ version: string; }&gt;</code>

**Since:** 7.0.0

--------------------


### Interfaces


#### PrintBase64Options

Options for printing base64 encoded data.

| Prop           | Type                | Description                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 | Since |
| -------------- | ------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----- |
| **`data`**     | <code>string</code> | Valid base64 encoded string representing the file content. The base64 string should NOT include the data URL prefix (e.g., "data:application/pdf;base64,"). Only provide the raw base64 encoded content. **Performance Considerations:** - Base64 encoding increases data size by approximately 33% - Large files (&gt;5MB) may cause memory issues when decoding - Consider using printFile() for large documents **Platform Notes:** - **iOS**: Decoded to NSData and passed to UIPrintInteractionController - **Android**: Decoded to byte array and written to temporary file - **Web**: Converted to Blob for printing | 7.0.0 |
| **`mimeType`** | <code>string</code> | MIME type of the base64 encoded data. **Supported types:** - `application/pdf` - PDF documents - `image/jpeg` - JPEG images - `image/png` - PNG images - `image/gif` - GIF images (iOS/Android only) - `image/heic` - HEIC images (iOS only) - `image/heif` - HEIF images (iOS only) **Platform Support:** - All platforms support PDF, JPEG, and PNG - GIF support varies by platform - HEIC/HEIF are iOS-specific formats                                                                                                                                                                                                 | 7.0.0 |


#### PrintFileOptions

Options for printing files from device storage.

| Prop           | Type                | Description                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              | Default                                                    | Since |
| -------------- | ------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ---------------------------------------------------------- | ----- |
| **`path`**     | <code>string</code> | Path to the file to print. **iOS Path Formats:** - `file://` URL: Full file URL path - Relative path: Path relative to app's documents directory - Must be within app's accessible directories (documents, temporary, cache) **Android Path Formats:** - `content://` URI: Content provider URI (recommended for external files) - `file://` path: Direct file system path - Must have read permission for the file **Common Use Cases:** - App documents: Files saved in app's document directory - Downloads: Files from system downloads folder (use content:// on Android) - Temporary files: Files in app's temporary/cache directory - Shared storage: Files from external storage (Android, requires permissions) |                                                            | 7.0.0 |
| **`mimeType`** | <code>string</code> | MIME type of the file. **Platform Behavior:** - **Android**: REQUIRED for content:// URIs. Helps the system determine how to handle the file. Optional for file:// paths (auto-detected from extension). - **iOS**: Ignored. File type is auto-detected from file extension. - **Web**: Optional. Auto-detected if not provided. **Common MIME Types:** - `application/pdf` - PDF documents - `image/jpeg` - JPEG images - `image/png` - PNG images - `image/gif` - GIF images                                                                                                                                                                                                                                           | <code>Undefined (auto-detected from file extension)</code> | 7.0.0 |


#### PrintHtmlOptions

Options for printing HTML content.

| Prop       | Type                | Description                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           | Since |
| ---------- | ------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----- |
| **`html`** | <code>string</code> | HTML content to print. **Content Requirements:** - Should be a complete HTML document with `&lt;html&gt;`, `&lt;head&gt;`, and `&lt;body&gt;` tags - Can include inline CSS styles or `&lt;style&gt;` tags - External resources (images, fonts) should use absolute URLs - JavaScript is not executed during print rendering **Print Optimization Tips:** - Use `@media print` CSS rules for print-specific styling - Control page breaks with `page-break-before`, `page-break-after`, `page-break-inside` - Hide UI elements using `.no-print { display: none; }` class - Adjust font sizes for readability (12pt is standard for print) - Use print-friendly colors (avoid dark backgrounds) **Platform Rendering:** - **iOS**: Rendered in WKWebView before printing - **Android**: Rendered in WebView before printing - **Web**: Rendered in hidden iframe before printing **Character Encoding:** - UTF-8 is recommended and default - Include charset in HTML: `&lt;meta charset="UTF-8"&gt;` | 7.0.0 |


#### PrintPdfOptions

Options for printing PDF documents.

| Prop       | Type                | Description                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        | Since |
| ---------- | ------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ----- |
| **`path`** | <code>string</code> | Path to the PDF document. **iOS Path Formats:** - `file://` URL: Full file URL path to PDF document - Relative path: Path relative to app's documents directory - Must be within app's accessible directories (documents, temporary, cache) - PDF must be valid and not password-protected **Android Path Formats:** - `content://` URI: Content provider URI (recommended for external PDFs) - `file://` path: Direct file system path to PDF - Must have read permission for the file - Supports both single-page and multi-page PDFs **Web Path Formats:** - Relative or absolute path accessible from web context - Must be a valid PDF file **Validation:** - File must exist at the specified path - File must be a valid PDF (checked by magic number/header) - File must be readable by the app **Common Sources:** - App documents: PDFs saved in app's document directory - Downloads: PDFs from system downloads (use content:// on Android) - Generated PDFs: Temporary PDFs created by the app - Network downloads: PDFs downloaded and saved locally | 7.0.0 |


#### PrintIframeOptions

Options for printing iframe content.

| Prop           | Type                | Description                                                                                                    | Since  |
| -------------- | ------------------- | -------------------------------------------------------------------------------------------------------------- | ------ |
| **`selector`** | <code>string</code> | CSS selector for the iframe element to print. The selector must match a single iframe in the current document. | 8.0.19 |


#### PrintWebViewOptions

Options for printing the web view. Each one only sets where the print
dialog starts; the user can still change it there. On web they are
ignored: `window.print()` takes no settings, so use CSS `@page` there.

| Prop              | Type                                            | Description                                                                                                                                                                                                                                                                                                                                                                     | Since |
| ----------------- | ----------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----- |
| **`orientation`** | <code>'portrait' \| 'landscape'</code>          | Page orientation the print dialog starts with. Omitted, the printer's default applies.                                                                                                                                                                                                                                                                                          | 8.2.0 |
| **`monochrome`**  | <code>boolean</code>                            | Start the print dialog in black and white (`true`) or colour (`false`). Omitted, the printer's default applies.                                                                                                                                                                                                                                                                 | 8.2.0 |
| **`paperSize`**   | <code>{ width: number; height: number; }</code> | Paper width and height in millimetres, given portrait; `orientation` turns it. Android starts on the printer's paper of that size (Save as PDF included), iOS on the printer's closest paper. The size isn't guaranteed: on Android, a printer that doesn't offer it starts on its default paper, still in the given orientation. Omitted, the printer's default paper applies. | 8.2.0 |

</docgen-api>

## Android Configuration

### ProGuard

If you are using ProGuard, add the following rules to your `proguard-rules.pro` file:

```pro
-keep class com.capgo.printer.** { *; }
```

### Variables

You can configure the following project variables in your `variables.gradle` file:

```gradle
ext {
  androidxDocumentFileVersion = '1.0.1'
  androidxPrintVersion = '1.0.0'
}
```

## Platform Support

| Platform | Supported |
| -------- | --------- |
| iOS      | ✅        |
| Android  | ✅        |
| Web      | ✅        |

## Notes

### Large Files

When printing base64 encoded data, large files can lead to app crashes due to memory constraints. For large files, it's recommended to save them to the device first and use `printFile()` instead.

### Web Platform

On the web platform:
- `printWebView()` triggers the browser's native print dialog
- Other methods create an iframe and print its content
- Some browsers may have security restrictions on printing certain file types

### Print Styles

When printing web content, you can use CSS media queries to customize the print output:

```css
@media print {
  /* Your print styles here */
  body {
    font-size: 12pt;
  }
  .no-print {
    display: none;
  }
}
```
