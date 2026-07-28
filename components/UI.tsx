import Link from "next/link";
import type { ReactNode } from "react";
export function Eyebrow({children}:{children:ReactNode}){return <div className="eyebrow">{children}</div>}
export function PageHero({eyebrow,title,text,actions}:{eyebrow:string,title:string,text:string,actions?:ReactNode}){return <section className="page-hero"><div className="shell narrow"><Eyebrow>{eyebrow}</Eyebrow><h1>{title}</h1><p className="lead">{text}</p>{actions&&<div className="actions">{actions}</div>}</div></section>}
export function CTA(){return <section className="cta"><div className="shell narrow"><h2>Ready to make something together?</h2><p>Find the right creative experience for your team, or join a growing community of artists.</p><div className="actions center"><Link className="button" href="/workshops">Find a workshop</Link><Link className="button button-outline-dark" href="/register?type=artist">Apply as an artist</Link></div></div></section>}
