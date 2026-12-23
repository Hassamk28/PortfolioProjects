"""SANITIZED EXAMPLE. This is not the production script.

It makes a fake combined PDF, then splits it into one PDF per route.
"""
import re
from pathlib import Path

from pypdf import PdfReader, PdfWriter
from reportlab.pdfgen import canvas

ROUTE = re.compile(r"Route:\s*([A-Za-z0-9-]+)")


def make_fake_pdf(path: Path) -> None:
    """Create a small PDF. Route Demo-02 has two pages."""
    pdf = canvas.Canvas(str(path))
    for route in ["Demo-01", "Demo-02", "Demo-02", "Demo-03"]:
        pdf.drawString(72, 720, f"Route: {route}")
        pdf.drawString(72, 700, "SAMPLE DATA, NOT A REAL ROUTE SHEET")
        pdf.showPage()
    pdf.save()


def split_by_route(source: Path, out_dir: Path) -> dict[str, int]:
    """Write one PDF per route and return the page count for each."""
    reader = PdfReader(source)
    writers: dict[str, PdfWriter] = {}
    for number, page in enumerate(reader.pages, start=1):
        match = ROUTE.search(page.extract_text() or "")
        if not match:
            raise ValueError(f"No route found on page {number}")
        writers.setdefault(match.group(1), PdfWriter()).add_page(page)

    out_dir.mkdir(parents=True, exist_ok=True)
    counts = {}
    for route, writer in writers.items():
        target = out_dir / f"{route}.pdf"
        writer.write(target)
        counts[route] = len(PdfReader(target).pages)

    if sum(counts.values()) != len(reader.pages):
        raise ValueError("Page count does not match the source PDF")
    return counts


if __name__ == "__main__":
    combined = Path("sample_routes.pdf")
    make_fake_pdf(combined)
    for route, pages in split_by_route(combined, Path("split_routes")).items():
        print(f"{route}: {pages} page(s)")
