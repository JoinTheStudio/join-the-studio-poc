import Image from "next/image";
import Link from "next/link";
export function Logo() { return <Link href="/" className="logo-link" aria-label="Join The Studio home"><Image src="/images/logo.svg" alt="Join The Studio" width={132} height={54} priority /></Link>; }
