"use client";
import Link from "next/link";
import { useState } from "react";
import { Logo } from "./Logo";

const links = [
  ["How it works", "/how-it-works"], ["Disciplines", "/disciplines"], ["Workshops", "/workshops"],
  ["Featured artists", "/artists"], ["For companies", "/for-companies"], ["For artists", "/for-artists"], ["About", "/about"]
];

export function Header() {
 const [open,setOpen]=useState(false);
 return <header className="site-header"><div className="shell header-inner"><Logo/><button className="menu-button" aria-label="Toggle menu" onClick={()=>setOpen(!open)}>☰</button><nav className={open?"nav open":"nav"}>{links.map(([label,href])=><Link key={href} href={href} onClick={()=>setOpen(false)}>{label}</Link>)}<Link className="login-link" href="/login">Log in</Link><Link className="button button-small" href="/register">Get started</Link></nav></div></header>
}
