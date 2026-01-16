import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "회의 서포트 - Meeting Support",
  description: "효율적인 회의 진행을 위한 도구",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="ko">
      <body className="antialiased">
        {children}
      </body>
    </html>
  );
}
