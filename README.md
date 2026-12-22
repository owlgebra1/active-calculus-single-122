# 122 Textbook

**122 Textbook** is our name for the version of *Active Calculus* in this repository, adapted for MA 122 at the University of South Carolina. It has no trigonometry and covers chapters 1-6. The title inside the book is still *Active Calculus*, so use the name "122 Textbook" to tell this version from the original.

## Which files to host

1. Open the **Actions** tab, choose **PreTeXt-CLI Actions**, and click **Run workflow** on the `main` branch.
2. When the run finishes, open it and download **122-Textbook-Website** from the Artifacts list. This is the version to host.
3. Unzip it and copy everything inside to a folder on a web server. It is a set of ordinary web pages; the first page is `index.html`.

**122-Textbook-PDF** is the PDF of the same book. Do not host the `deploy` download: it also contains a page set labeled "1st Ed".

## WeBWorK problems

The web pages are hosted on a web server, and they load the live exercises from a WeBWorK server. That server is set in the `<webwork>` element near the end of `publication/publication_ed2.ptx`, and again in `publication/publication_ed2_print.ptx` for the PDF. It currently points to the original author's setup, `webwork-dev.uleth.ca`.

To use our own WeBWorK server, change the server, course, user, and password in both files and run the workflow again. The server needs:

- the Open Problem Library (181 of the section exercises come from it), and
- the problem files in the `csafranski/` folder (78 of the section exercises). These are not in this repository, so ask the original authors for them.

The WeBWorK administrator also needs to set up the course for PreTeXt: see the [PreTeXt course setup instructions](https://pretextbook.org/doc/guide/html/webwork-course-configuration.html).

---

# active-calculus-single-mbx
Repository for Active Calculus (single variable)

If you just want to read the book, *Active Calculus* is available from [activecalculus.org](https://activecalculus.org/). If you need to build it for yourself or make edits to the source code, then this is the repository for you.

# quickstart instructions
1. Ensure you have version 1.7.0 or higher of the PreTeXt CLI installed. With the upgrade to 1.7.0, there is no longer a need to first build WeBWorK representations.
1. If building for Runestone Interactive, `pretext build runestone` will suffice.
1. If building for HTML, `pretext build html` is what you need.